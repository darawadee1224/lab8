import 'package:flutter/material.dart';
import '../models/attraction.dart';
import '../data/attractions.dart';

class RainySeasonRankScreen extends StatefulWidget {
  const RainySeasonRankScreen({super.key});

  @override
  State<RainySeasonRankScreen> createState() => _RainySeasonRankScreenState();
}

class _RainySeasonRankScreenState extends State<RainySeasonRankScreen> {
  String query = '';
  String selectedTag = 'ทั้งหมด';

  late List<Attraction> currentList;

  @override
  void initState() {
    super.initState();
    // initialize ordering by score (desc)
    currentList = List<Attraction>.from(sampleAttractions);
    currentList.sort((b, a) => a.score.compareTo(b.score));
  }

  List<String> get tags {
    final s = <String>{'ทั้งหมด'};
    for (final a in sampleAttractions) {
      s.addAll(a.tags);
    }
    return s.toList();
  }

  List<Attraction> get filtered {
    final q = query.toLowerCase();
    var list = currentList.where((a) {
      final matchQuery =
          a.name.toLowerCase().contains(q) || a.province.toLowerCase().contains(q);
      final matchTag = selectedTag == 'ทั้งหมด' || a.tags.contains(selectedTag);
      return matchQuery && matchTag;
    }).toList();
    return list;
  }

  void openDetail(Attraction a) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                a.name,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  a.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, size: 48),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text('${a.province} • คะแนน ${a.score.toStringAsFixed(1)}'),
            const SizedBox(height: 8),
            Text(a.description),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: a.tags.map((t) => Chip(label: Text(t))).toList(),
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFiltering = query.isNotEmpty || selectedTag != 'ทั้งหมด';

    return Scaffold(
      // make app bar transparent so the gradient background shows through
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'จัดอันดับสถานที่ท่องเที่ยว (ฤดูฝน)',
          style: TextStyle(color: const Color.fromARGB(255, 11, 10, 12)),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 238, 237, 240), // very light lavender
              Color.fromARGB(255, 250, 249, 252),
              Color.fromARGB(255, 251, 249, 253),
            ],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'ค้นหาชื่อหรือจังหวัด',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => setState(() => query = v),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: selectedTag,
                  items: tags.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => selectedTag = v);
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: isFiltering
                ? ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (ctx, i) {
                      final a = filtered[i];
                      // When filtering, still allow delete via swipe, but confirm first
                      return Dismissible(
                        key: ValueKey(a.id),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (_) async {
                          return await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('ยืนยันการลบ'),
                                  content: Text('ต้องการลบ "${a.name}" ออกจากอันดับ ใช่หรือไม่?'),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('ยกเลิก')),
                                    TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('ลบ')),
                                  ],
                                ),
                              ) ??
                              false;
                        },
                        onDismissed: (direction) {
                          // remove from underlying currentList (persistent ordering)
                          final removedIndex = currentList.indexWhere((e) => e.id == a.id);
                          Attraction? removed;
                          if (removedIndex != -1) {
                            removed = currentList.removeAt(removedIndex);
                          }
                          setState(() {});

                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('ลบ ${a.name}'),
                              action: SnackBarAction(
                                label: 'UNDO',
                                onPressed: () {
                                  if (removed != null) {
                                    setState(() {
                                      final insertIndex = removedIndex != -1 ? removedIndex : currentList.length;
                                      currentList.insert(insertIndex, removed!);
                                    });
                                  }
                                },
                              ),
                            ),
                          );
                        },
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: Card(
                          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          child: ListTile(
                            onTap: () => openDetail(a),
                            leading: SizedBox(
                              width: 80,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.network(
                                  a.imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (c, e, s) => Container(
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.broken_image),
                                  ),
                                ),
                              ),
                            ),
                            title: Text(a.name),
                            subtitle: Text('${a.province} • ${a.tags.join(', ')}'),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(a.score.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text('#${i + 1}'),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : ReorderableListView.builder(
                    itemCount: currentList.length,
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        if (newIndex > oldIndex) newIndex -= 1;
                        final item = currentList.removeAt(oldIndex);
                        currentList.insert(newIndex, item);
                      });
                    },
                    buildDefaultDragHandles: true,
                    itemBuilder: (ctx, i) {
                      final a = currentList[i];
                      // In reorder mode, also allow swipe-to-delete with confirm + undo
                      return Dismissible(
                        key: ValueKey(a.id),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (_) async {
                          return await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('ยืนยันการลบ'),
                                  content: Text('ต้องการลบ "${a.name}" ออกจากอันดับ ใช่หรือไม่?'),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('ยกเลิก')),
                                    TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('ลบ')),
                                  ],
                                ),
                              ) ??
                              false;
                        },
                        onDismissed: (direction) {
                          final removed = currentList.removeAt(i);
                          setState(() {});
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('ลบ ${removed.name}'),
                              action: SnackBarAction(
                                label: 'UNDO',
                                onPressed: () {
                                  setState(() {
                                    currentList.insert(i, removed);
                                  });
                                },
                              ),
                            ),
                          );
                        },
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: Card(
                          key: ValueKey(a.id),
                          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          child: ListTile(
                            leading: SizedBox(
                              width: 80,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.network(
                                  a.imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (c, e, s) => Container(
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.broken_image),
                                  ),
                                ),
                              ),
                            ),
                            title: Text(a.name),
                            subtitle: Text('${a.province} • ${a.tags.join(', ')}'),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(a.score.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text('#${i + 1}'),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    ),
  ),
);
  }
}
