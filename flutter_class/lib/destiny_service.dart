class DistinyModel {
  final String story;

  final String choice1;

  final String choice2;

  DistinyModel({
    required this.story,

    required this.choice1,

    required this.choice2,
  });
}

class DistinyService {
  int storyNumber = 0;

  List<DistinyModel> story = [
    DistinyModel(
      story:
          'A small bird was afraid to fly and stayed on the branch, watching others soar above.',

      choice1: 'Flap my wings and try to fly.',

      choice2: 'Stay on the branch and wait.',
    ),

    DistinyModel(
      story:
          'The bird flapped nervously and slowly lifted off the branch, surprised she could actually fly!',

      choice1: 'Keep flying bravely.',

      choice2: 'Go back to the branch.',
    ),

    DistinyModel(
      story: 'A tiny drop of water felt useless and complained to the ocean.',

      choice1: 'Join the other drops and form the ocean.',

      choice2: 'Stay alone and feel small.',
    ),

    DistinyModel(
      story:
          'The drop joins others, and together they form the mighty ocean, feeling strong and important.',

      choice1: 'Celebrate with the ocean.',

      choice2: '',
    ),

    DistinyModel(
      story:
          'The drop stayed alone, dried in the sun, and learned that small efforts alone have little impact.',

      choice1: 'Restart',

      choice2: '',
    ),

    DistinyModel(
      story:
          'A tortoise challenged a boastful hare to a race. The hare laughed and ran ahead, taking a nap midway.',

      choice1: 'Sleep like the hare and relax.',

      choice2: 'Keep moving slowly like the tortoise.',
    ),

    DistinyModel(
      story:
          'The tortoise kept walking steadily and surprisingly won the race while the hare slept.',

      choice1: 'Celebrate the victory.',

      choice2: '',
    ),

    DistinyModel(
      story:
          'A young boy loved playing under an old tree. Years later he returned tired and asked the tree for help to repair his home.',

      choice1: 'Take the branches and fix my home.',

      choice2: 'Ask the tree to grow more branches.',
    ),

    DistinyModel(
      story:
          'The boy used the branches to repair his home. The tree was happy to help and felt fulfilled.',

      choice1: 'Thank the tree and leave.',

      choice2: '',
    ),

    DistinyModel(
      story:
          'The boy asked the tree to grow more branches. The tree had nothing left but was still happy to see him.',

      choice1: 'Reflect and learn from the tree.',

      choice2: '',
    ),
  ];

  String getStory() {
    return story[storyNumber].story;
  }

  String getChoice1() {
    return story[storyNumber].choice1;
  }

  String getChoice2() {
    return story[storyNumber].choice2;
  }

  void getNextStory(int choice) {
    if (storyNumber == 0 && choice == 1) {
      storyNumber = 1;
    } else if (storyNumber == 0 && choice == 2) {
      storyNumber = 2;
    } else if (storyNumber == 1 && choice == 1) {
      storyNumber = 2;
    } else if (storyNumber == 1 && choice == 2) {
      storyNumber = 3;
    } else if (storyNumber == 2 && choice == 1) {
      storyNumber = 5;
    } else if (storyNumber == 2 && choice == 2) {
      storyNumber = 4;
    } else if (storyNumber >= 3) {
      reset();
    }
  }

  void reset() {
    storyNumber = 0;
  }
}
