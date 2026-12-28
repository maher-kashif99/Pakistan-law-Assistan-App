import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

/// Configuration for the Qwen2.5-Coder-1.5B-Instruct Pakistan-law LoRA model.
///
/// The fine-tuned model lives under `trained_models/law_qa_lora/` (source of
/// truth). The small config / chat-template files are bundled as Flutter assets
/// under `assets/models/law_qa_lora/` so the prompt format travels with the app.
///
/// The full Qwen base model (~1.3 GB) and the `.safetensors` adapter weights
/// are NOT shipped inside the Flutter bundle — Flutter cannot execute PyTorch
/// weights directly and the bundle size would be prohibitive. Instead this
/// service sends formatted prompts to a configurable inference endpoint where
/// `Qwen/Qwen2.5-Coder-1.5B-Instruct` + the LoRA adapter is loaded (e.g. a
/// self-hosted TGI / vLLM / llama.cpp server, or a hosted API).
class AiLegalModelConfig {
  const AiLegalModelConfig({
    required this.baseModel,
    required this.adapterAssetPath,
    required this.chatTemplateAssetPath,
    required this.inferenceEndpoint,
    this.requestTimeout = const Duration(seconds: 120),
    this.enabled = true,
  });

  /// Base model identifier (matches adapter_config.json).
  final String baseModel;

  /// Bundled adapter config asset.
  final String adapterAssetPath;

  /// Bundled Jinja chat template asset used to format prompts.
  final String chatTemplateAssetPath;

  /// HTTP inference endpoint that serves the model.
  ///
  /// Examples:
  ///   - Local server (Android emulator): 'http://10.0.2.2:8000/generate'
  ///   - Local server (physical device): 'http://your-pc-ip:8000/generate'
  ///   - Hosted API: 'https://your-api.example.com/v1/generate'
  /// Set via the `LAW_MODEL_ENDPOINT` environment variable or leave empty to
  /// run in fallback (keyword-based) mode.
  final String inferenceEndpoint;

  final Duration requestTimeout;
  final bool enabled;
}

/// Result returned by [AiLegalService.generateLegalResponse].
class AiLegalResponse {
  const AiLegalResponse({
    required this.content,
    this.fromModel = false,
    this.error,
  });

  /// The assistant's reply text.
  final String content;

  /// Whether the content was produced by the model (true) or the fallback
  /// (false).
  final bool fromModel;

  /// Non-null when the model could not be reached / was not configured.
  final String? error;
}

/// Integrates the fine-tuned Qwen2.5-Coder-1.5B Pakistan-law LoRA model as the
/// app's AI legal assistant.
///
/// Flow:
///   1. Loads the bundled chat template from assets.
///   2. Formats the user query using the model's chat template
///      (`system` / `user` / `assistant` turns in Qwen ChatML format).
///   3. POSTs the prompt to [AiLegalModelConfig.inferenceEndpoint].
///   4. Returns the generated legal answer, falling back gracefully when the
///      endpoint is unreachable or not configured.
class AiLegalService {
  AiLegalService(this._config);

  final AiLegalModelConfig _config;

  String? _chatTemplate;

  Future<String> _loadChatTemplate() async {
    _chatTemplate ??= await rootBundle.loadString(
      _config.chatTemplateAssetPath,
    );
    return _chatTemplate!;
  }

  /// Builds the prompt the fine-tuned model expects.
  ///
  /// Reproduces the non-tools branch of `chat_template.jinja` (Qwen ChatML):
  ///   <|im_start|>system\n`system prompt`<|im_end|>
  ///   <|im_start|>user\n`query`<|im_end|>
  ///   <|im_start|>assistant\n

  /// Verified legal facts injected into the prompt so the small model does
  /// not invent section numbers. Only well-established provisions are listed.
  static const Map<String, String> _verifiedFacts = {
    'theft|steal|stolen|chori':
        'Theft is defined in PPC Section 378 and punished under PPC Section 379: imprisonment of either description up to 3 years, or fine, or both. Section 380 covers theft in a dwelling house (up to 7 years).',
    'murder|kill|qatal|302':
        'Qatl-e-amd (intentional murder) is defined in PPC Section 300 and punished under PPC Section 302: death, or imprisonment for life, as tazir, depending on the case and wali compromise under Sections 309-310.',
    'rape|zina|376':
        'Rape is defined in PPC Section 375 and punished under PPC Section 376: death or imprisonment for life; gang rape carries death or life imprisonment.',
    'robbery|dacoity|392|snatch':
        'Robbery is defined in PPC Section 390 and punished under Section 392 (up to 10 years rigorous imprisonment and fine; up to 14 years on a highway at night). Dacoity is Section 391, punished under Section 395 (life or up to 10 years rigorous imprisonment and fine).',
    'cheque|check bounce|489':
        'Dishonour of a cheque is PPC Section 489-F: imprisonment up to 3 years, or fine, or both.',
    'fir|first information':
        'An FIR is registered under Section 154 of the Code of Criminal Procedure 1898 at the police station for a cognizable offence. If police refuse, remedies include the SP/DSP, Justice of Peace under CrPC Sections 22-A/22-B, or a private complaint under Section 200 CrPC.',
    'bail|zamanat':
        'Bail is governed by CrPC Sections 496-498. Bailable offences: bail as of right under Section 496. Non-bailable: court discretion under Section 497; offences punishable with death or life imprisonment generally bar bail except in specified cases.',
    'khula|divorce|talaq':
        'Khula is sought in Family Court under the West Pakistan Family Courts Act 1964; the court must attempt reconciliation. Talaq effectiveness requires notice to the Union Council under Section 7 of the Muslim Family Laws Ordinance 1961, with a 90-day reconciliation period before the certificate of effectiveness.',
    'custody|hizanat|bach':
        'Child custody (hizanat) is decided by the Guardian Court under the Guardians and Wards Act 1890; the welfare of the minor is the paramount consideration.',
    'inheritance|wirasat|share':
        'Inheritance shares follow Islamic law as applied in Pakistan (e.g. a widow gets 1/8 with children, 1/4 without; a widower gets 1/4 with children, 1/2 without). Succession certificate is obtained under the Succession Act 1925.',
    'cyber|online fraud|peca|hack':
        'Cybercrime is covered by the Prevention of Electronic Crimes Act 2016 (PECA); complaints go to the National Cyber Crime Investigation Agency (NCCIA).',
    'rent|tenant|landlord|kiraya':
        'Rent disputes go to the Rent Controller under the applicable provincial rent law (e.g. Punjab Rented Premises Act 2009); eviction requires lawful grounds and due process.',
  };

  String _factsFor(String query) {
    final q = query.toLowerCase();
    final hits = <String>[];
    _verifiedFacts.forEach((keys, fact) {
      if (keys.split('|').any(q.contains)) hits.add(fact);
    });
    if (hits.isEmpty) return '';
    return '\n\nVERIFIED FACTS (use ONLY these section numbers; never invent a section number; if unsure, say the exact section should be verified):\n- ${hits.join('\n- ')}';
  }

  Future<String> _buildPrompt(String userQuery) async {
    final template =
        await _loadChatTemplate(); // ensures the bundled template is available
    // Use the loaded template if available, otherwise fall back to hardcoded format
    if (template.isNotEmpty && !template.contains('More Information Needed')) {
      // Template-based prompt formatting would go here
      // For now, use the hardcoded system prompt with the template structure
      const systemPrompt =
          '''You are a helpful AI legal assistant specialized in the laws of Pakistan. Provide accurate, concise legal information on family law (divorce, khula, talaq, custody, maintenance), property and inheritance law, criminal law (FIR, bail, arrest), civil law, corporate law, and tax law. Always reply in English unless the user asks in Urdu. End with a disclaimer that this is informational, not legal advice, and that the user should consult a qualified Pakistani lawyer for specific matters.''';
      return '<|im_start|>system\n$systemPrompt${_factsFor(userQuery)}<|im_end|>\n<|im_start|>user\n$userQuery<|im_end|>\n<|im_start|>assistant\n';
    }

    // Fallback: use hardcoded prompt (template not found or contains placeholder content)
    const systemPrompt =
        '''You are a helpful AI legal assistant specialized in the laws of Pakistan. Provide accurate, concise legal information on family law (divorce, khula, talaq, custody, maintenance), property and inheritance law, criminal law (FIR, bail, arrest), civil law, corporate law, and tax law. Always reply in English unless the user asks in Urdu. End with a disclaimer that this is informational, not legal advice, and that the user should consult a qualified Pakistani lawyer for specific matters.''';

    return '<|im_start|>system\n$systemPrompt${_factsFor(userQuery)}<|im_end|>\n<|im_start|>user\n$userQuery<|im_end|>\n<|im_start|>assistant\n';
  }

  /// Generate a legal response for the given user query.
  Future<AiLegalResponse> generateLegalResponse(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return const AiLegalResponse(content: '', fromModel: false);
    }

    if (!_config.enabled || _config.inferenceEndpoint.isEmpty) {
      return _fallbackResponse(
        trimmed,
        'No inference endpoint configured. Set AiLegalModelConfig.inferenceEndpoint (or the LAW_MODEL_ENDPOINT env var) to serve the bundled Qwen law model.',
      );
    }

    try {
      final prompt = await _buildPrompt(trimmed);
      final generated = await _callInferenceEndpoint(prompt);
      if (generated != null && generated.isNotEmpty) {
        return AiLegalResponse(content: generated, fromModel: true);
      }
    } catch (e) {
      // Endpoint unreachable — fall back below.
    }

    return _fallbackResponse(
      trimmed,
      'Unable to reach the model inference endpoint at ${_config.inferenceEndpoint}.',
    );
  }

  Future<String?> _callInferenceEndpoint(String prompt) async {
    final uri = Uri.parse(_config.inferenceEndpoint);
    final body = jsonEncode({
      'model': _config.baseModel,
      'prompt': prompt,
      'max_tokens': 256,
      'temperature': 0.3,
      'top_p': 0.9,
      'stop': ['<|im_end|>', '<|im_start|>'],
      'stream': false,
    });

    final response = await http
        .post(uri, headers: {'Content-Type': 'application/json'}, body: body)
        .timeout(_config.requestTimeout);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (data.containsKey('text') && data['text'] is String) {
        return data['text'] as String;
      }
      if (data.containsKey('generated_text') &&
          data['generated_text'] is String) {
        return data['generated_text'] as String;
      }
      if (data.containsKey('choices') && data['choices'] is List) {
        final choices = data['choices'] as List;
        if (choices.isNotEmpty && choices.first is Map) {
          final first = choices.first as Map;
          return (first['text'] ?? first['content']) as String?;
        }
      }
      return response.body;
    }
    return null;
  }

  AiLegalResponse _fallbackResponse(String query, String error) {
    final lower = query.toLowerCase();
    String content;
    if (lower.contains('divorce') ||
        lower.contains('khula') ||
        lower.contains('talaq')) {
      content =
          'In Pakistan, divorce can be initiated through Talaq (by the husband) or Khula (by the wife). '
          'For Talaq: pronounce talaq, send notice to the Union Council, observe a 90-day reconciliation '
          'period, and the divorce takes effect if reconciliation fails. For Khula: file a suit in the '
          'Family Court; the court attempts reconciliation and may grant Khula. Maintenance during Iddat '
          '(3 months) and child custody are decided by the welfare principle. This is informational, not '
          'legal advice — consult a family lawyer for your specific case.';
    } else if (lower.contains('property') ||
        lower.contains('inheritance') ||
        lower.contains('will')) {
      content =
          'Property and inheritance in Pakistan are governed mainly by Muslim personal law (Quran 4:11\u201312): '
          'sons generally receive twice the share of daughters; parents receive 1/6 each when there are '
          'children; a spouse receives 1/4 (husband) or 1/8 (wife). Property is transferred via Sale Deed, '
          'Gift Deed (Hiba), or Will (max 1/3 to non-heirs). Required documents typically include CNIC, Fard, '
          'Registry, and Mutation (Intiqal). Consult a property lawyer for your specific matter.';
    } else if (lower.contains('criminal') ||
        lower.contains('fir') ||
        lower.contains('bail') ||
        lower.contains('arrest')) {
      content =
          'Criminal law basics: register an FIR at the police station (Section 154 CrPC). Bail types include '
          'pre-arrest bail (Section 498 CrPC), post-arrest bail (Section 497 CrPC), and protective bail from '
          'the High Court. An accused has the right to remain silent, to a lawyer (state-provided if indigent), '
          'and to be produced before a magistrate within 24 hours. Key offences include murder (Section 302 PPC), '
          'hurt (Sections 337\u2013338 PPC), theft (Section 378 PPC), and cheating (Section 420 PPC). '
          'This is informational, not legal advice.';
    } else if (lower.contains('custody') || lower.contains('maintenance')) {
      content =
          'Child custody in Pakistan is decided by the Family Court on the welfare of the child. '
          'A parent can apply for custody/visitation and for maintenance for children (and, during marriage/iddat, for the wife). '
          'Keep documents ready: nikah nama, birth certificates/B-Form, income proof and expenses. '
          'This is general information, not legal advice — a family lawyer can assess your case.';
    } else if (lower.contains('rent') ||
        lower.contains('tenant') ||
        lower.contains('landlord')) {
      content =
          'Rent matters work best with a written rent agreement stating rent, deposit, duration and notice period. '
          'Eviction and rent disputes are usually taken to the Rent Controller/court of the area where the property is located. '
          'Do not vacate or withhold rent on verbal advice alone; keep receipts and notices in writing. '
          'This is general information, not legal advice.';
    } else if (lower.contains('cheque') ||
        lower.contains('check bounce') ||
        lower.contains('dishonour')) {
      content =
          'If a cheque is dishonoured, keep the original cheque and bank return memo, send a written legal notice promptly, '
          'and consult a lawyer about criminal and civil recovery options and limitation periods. '
          'Do not delay: deadlines matter. This is general information, not legal advice.';
    } else if (lower.contains('cyber') ||
        lower.contains('online fraud') ||
        lower.contains('harassment') ||
        lower.contains('peca')) {
      content =
          'For online fraud or harassment, preserve screenshots, links, numbers and transaction records, report on the platform, '
          'and file a complaint with the FIA cybercrime wing / nearest police station. Do not delete evidence or pay anyone who '
          'promises recovery. This is general information, not legal advice.';
    } else if (lower.contains('job') ||
        lower.contains('salary') ||
        lower.contains('termination') ||
        lower.contains('labour') ||
        lower.contains('labor')) {
      content =
          'Employment rights depend on your appointment letter/contract and applicable labour laws: notice period, unpaid wages, '
          'provident fund/EOBI where applicable, and protection against unlawful termination. Keep your contract, payslips and '
          'termination letter, and consider the labour department/court. This is general information, not legal advice.';
    } else if (lower.contains('consumer') ||
        lower.contains('refund') ||
        lower.contains('defective')) {
      content =
          'For defective goods or poor services, first complain to the seller in writing with your receipt, then consider the '
          'consumer protection authority/court in your province. Keep invoices, warranty cards and correspondence. '
          'This is general information, not legal advice.';
    } else if (lower.contains('lawyer') ||
        lower.contains('advocate') ||
        lower.contains('hire')) {
      content =
          'I can help you find the right lawyer. Use "Find Lawyers" from the home screen and filter by city, '
          'specialization, experience, fee, and rating. Specializations include Criminal Defense, Family Law, '
          'Civil/Property, Corporate, Tax, and Constitutional law. Would you like me to take you to lawyer search?';
    } else {
      content =
          'I can provide information on: Family Law (divorce, khula, custody), Property Law (inheritance, deeds, '
          'wills), Criminal Law (FIR, bail, arrest), Civil Law (contracts, recovery), Corporate Law, and Tax Law. '
          'Disclaimer: responses are informational, not legal advice. Consult a qualified lawyer for specific '
          'matters. Would you like me to explain a topic, find a lawyer, or help create a legal document?';
    }
    return AiLegalResponse(content: content, fromModel: false, error: error);
  }
}
