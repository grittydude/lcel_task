import 'dart:io';

import 'package:dotenv/dotenv.dart';
import 'package:langchain/langchain.dart';
import 'package:langchain_openai/langchain_openai.dart';

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    print('Usage: dart run main.dart "project description"');
    exit(1);
  }

  final projectDescription = args.first;

  final env = DotEnv()..load();

  final apiKey = env['OPENROUTER_API_KEY'];
  final modelName = env['MODEL_NAME'];

  if (apiKey == null || modelName == null) {
    print('Missing environment variables');
    exit(1);
  }

  String loadPrompt(String path) {
    return File(path).readAsStringSync();
  }

  final prompt1Text = loadPrompt('prompts/prompt1.txt');
  final prompt2Text = loadPrompt('prompts/prompt2.txt');
  final prompt3Text = loadPrompt('prompts/prompt3.txt');
  final prompt4Text = loadPrompt('prompts/prompt4.txt');
  final prompt5Text = loadPrompt('prompts/prompt5.txt');

  final llm = ChatOpenAI(
    apiKey: apiKey,
    baseUrl: 'https://openrouter.ai/api/v1',
    defaultOptions: ChatOpenAIOptions(model: modelName),
  );

  Future<String> runPrompt(
    String template,
    Map<String, dynamic> variables,
  ) async {
    final prompt = PromptTemplate.fromTemplate(
      template,
      partialVariables: variables,
    );

    final chain = prompt | llm | const StringOutputParser();

    final result = await chain.invoke(variables);

    return result.toString();
  }

  // Stage 1
  final stage1 = await runPrompt(prompt1Text, {
    'project_description': projectDescription,
  });

  print('\n==============================');
  print('STAGE 1');
  print('==============================');
  print(stage1);

  // Stage 2
  final stage2 = await runPrompt(prompt2Text, {'previous_output': stage1});

  print('\n==============================');
  print('STAGE 2');
  print('==============================');
  print(stage2);

  // Stage 3
  final stage3 = await runPrompt(prompt3Text, {'previous_output': stage2});

  print('\n==============================');
  print('STAGE 3');
  print('==============================');
  print(stage3);

  // Stage 4
  final stage4 = await runPrompt(prompt4Text, {'previous_output': stage3});

  print('\n==============================');
  print('STAGE 4');
  print('==============================');
  print(stage4);

  // Stage 5
  final finalAssessment = await runPrompt(prompt5Text, {
    'previous_output':
        '''
Stage 1:
$stage1

Stage 2:
$stage2

Stage 3:
$stage3

Stage 4:
$stage4
''',
  });

  print('\n==============================');
  print('FINAL ASSESSMENT');
  print('==============================');
  print(finalAssessment);
}
