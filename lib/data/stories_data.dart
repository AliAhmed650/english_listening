import '../models/story.dart';

const List<String> kCategories = [
  'الحياة اليومية',
  'الحيوانات',
  'المغامرات',
];

const List<Story> kStories = [
  // ===== الحياة اليومية =====
  Story(
    id: 's1',
    title: 'A New Morning',
    category: 'الحياة اليومية',
    level: StoryLevel.beginner,
    text:
        'Sarah wakes up early every day. She drinks a cup of tea and reads '
        'the news. Then she walks to work. She likes the fresh morning air. '
        'Work starts at nine o\'clock.',
  ),
  Story(
    id: 's2',
    title: 'The Coffee Shop',
    category: 'الحياة اليومية',
    level: StoryLevel.beginner,
    text:
        'Tom goes to a small coffee shop near his house. He orders a cup of '
        'coffee and a piece of cake. The shop is quiet and warm. He reads a '
        'book while he waits for his friend.',
  ),
  Story(
    id: 's3',
    title: 'A Busy Weekend',
    category: 'الحياة اليومية',
    level: StoryLevel.intermediate,
    text:
        'On Saturday morning, Lina cleaned her apartment and did the '
        'laundry. In the afternoon, she visited her parents and helped her '
        'mother cook dinner. In the evening, she called her best friend and '
        'they talked about their plans for next month.',
  ),

  // ===== الحيوانات =====
  Story(
    id: 's4',
    title: 'The Little Cat',
    category: 'الحيوانات',
    level: StoryLevel.beginner,
    text:
        'There is a little cat in the garden. The cat is white and small. '
        'It likes to play with a ball. Every evening, it sleeps under a '
        'big tree.',
  ),
  Story(
    id: 's5',
    title: 'The Clever Fox',
    category: 'الحيوانات',
    level: StoryLevel.intermediate,
    text:
        'A fox lived near a quiet forest. One day, the fox saw a farmer '
        'carrying a basket of eggs. The fox waited behind a tree and '
        'watched carefully. When the farmer put the basket down, the fox '
        'ran and took one egg, then disappeared into the forest.',
  ),
  Story(
    id: 's6',
    title: 'Dolphins of the Ocean',
    category: 'الحيوانات',
    level: StoryLevel.advanced,
    text:
        'Dolphins are among the most intelligent animals in the ocean. '
        'They live in groups called pods and communicate using clicks and '
        'whistles. Scientists believe dolphins can recognize themselves in '
        'a mirror, a rare ability shared by only a few species on Earth.',
  ),

  // ===== المغامرات =====
  Story(
    id: 's7',
    title: 'The Lost Key',
    category: 'المغامرات',
    level: StoryLevel.beginner,
    text:
        'Ahmed lost his house key. He looked in his bag, but it was not '
        'there. He looked under the sofa. Finally, he found the key in his '
        'jacket pocket.',
  ),
  Story(
    id: 's8',
    title: 'The Mountain Trip',
    category: 'المغامرات',
    level: StoryLevel.intermediate,
    text:
        'Last summer, Omar and his friends decided to climb a mountain '
        'near their city. They started early in the morning and carried '
        'water and food in their bags. The path was difficult, but the '
        'view from the top was worth every step.',
  ),
  Story(
    id: 's9',
    title: 'The Storm at Sea',
    category: 'المغامرات',
    level: StoryLevel.advanced,
    text:
        'The small fishing boat was far from the shore when dark clouds '
        'began to gather. Within minutes, strong winds and heavy rain '
        'surrounded the crew. The captain remained calm, guiding the boat '
        'carefully until they reached the safety of the harbor just before '
        'sunset.',
  ),
];
