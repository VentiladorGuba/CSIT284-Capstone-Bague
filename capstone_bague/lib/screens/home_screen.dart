import 'package:capstone_bague/models/item.dart';
import 'package:capstone_bague/services/item_service.dart';
import 'package:capstone_bague/widgets/item_card.dart';
import 'package:flutter/material.dart';
import 'package:capstone_bague/screens/item_detail_screen.dart';
import 'package:capstone_bague/screens/post_item_screen.dart';

enum FeedFilter { all, lost, found }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = ItemService();
  FeedFilter _filter = FeedFilter.all;

  @override
  void initState() {
    super.initState();
    _service.seedIfEmpty();
  }

  List<Item> _applyFilter(List<Item> items) {
    switch (_filter) {
      case FeedFilter.all:
        return items;
      case FeedFilter.lost:
        return items.where((i) => i.type == ItemType.lost).toList();
      case FeedFilter.found:
        return items.where((i) => i.type == ItemType.found).toList();
    }
  }

  void _openDetail(Item item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ItemDetailScreen(item: item)),
    );
  }

  void _openPostScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PostItemScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lost & Found Board')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<FeedFilter>(
                segments: const [
                  ButtonSegment(value: FeedFilter.all, label: Text('All')),
                  ButtonSegment(value: FeedFilter.lost, label: Text('Lost')),
                  ButtonSegment(value: FeedFilter.found, label: Text('Found')),
                ],
                selected: {_filter},
                onSelectionChanged: (selection) =>
                    setState(() => _filter = selection.first),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Item>>(
              stream: _service.watchItems(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text('Something went wrong:\n${snapshot.error}'),
                    ),
                  );
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final items = _applyFilter(snapshot.data ?? []);
                if (items.isEmpty) {
                  return const Center(child: Text('Nothing here yet...'));
                }

                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return ItemCard(
                      item: item,
                      onTap: () => _openDetail(item),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openPostScreen,
        icon: const Icon(Icons.add_outlined),
        label: const Text('Post item'),
      ),
    );
  }
}
