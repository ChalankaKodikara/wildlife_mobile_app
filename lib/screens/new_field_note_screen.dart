import 'package:flutter/material.dart';

class NewFieldNoteScreen extends StatelessWidget {
  const NewFieldNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF19D34A);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "New Field Note",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 14),
            child: Center(
              child: Text(
                "Draft",
                style: TextStyle(color: green, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),

      // ✅ This prevents keyboard from covering inputs
      resizeToAvoidBottomInset: true,

      body: SafeArea(
        child: Column(
          children: [
            // ✅ Scrollable form area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                child: Column(
                  children: const [
                    _SectionCard(),
                    SizedBox(height: 12),
                    _GeneralInfo(),
                    SizedBox(height: 12),
                    _Environment(),
                    SizedBox(height: 12),
                    _Evidence(),
                    SizedBox(height: 12),
                    _Location(),
                    SizedBox(height: 12),
                    _FieldNotes(),
                    SizedBox(height: 80), // ✅ space so last field not hidden
                  ],
                ),
              ),
            ),

            // ✅ Fixed bottom submit button
            Container(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                    color: Colors.black.withOpacity(0.06),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    // TODO: submit logic
                  },
                  icon: const Icon(Icons.send, color: Colors.white),
                  label: const Text(
                    "Submit Record",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10,
      width: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

class _GeneralInfo extends StatelessWidget {
  const _GeneralInfo();

  @override
  Widget build(BuildContext context) {
    return _Block(
      title: "General Info",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Entry Name",
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: "e.g. Morning Forest Walk",
              filled: true,
              fillColor: const Color(0xFFF6F7F9),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Environment extends StatelessWidget {
  const _Environment();

  @override
  Widget build(BuildContext context) {
    return _Block(
      title: "Environment",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Temperature",
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "22",
                    filled: true,
                    fillColor: const Color(0xFFF6F7F9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "°C",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Evidence extends StatelessWidget {
  const _Evidence();

  @override
  Widget build(BuildContext context) {
    return _Block(
      title: "Evidence",
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 22),
        decoration: BoxDecoration(
          color: const Color(0xFFF6FFF7),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFBFEFC9), width: 1),
        ),
        child: Column(
          children: const [
            Icon(Icons.photo_camera, size: 28, color: Color(0xFF19D34A)),
            SizedBox(height: 8),
            Text("Add Media", style: TextStyle(fontWeight: FontWeight.w800)),
            SizedBox(height: 4),
            Text(
              "Photos or Videos (Max 10MB)",
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class _Location extends StatelessWidget {
  const _Location();

  @override
  Widget build(BuildContext context) {
    return _Block(
      titleRow: Row(
        children: [
          const Expanded(
            child: Text(
              "Location",
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFEFFFF2),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              "GPS ACTIVE",
              style: TextStyle(
                color: Color(0xFF19D34A),
                fontWeight: FontWeight.w800,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
      child: Container(
        height: 140,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF6F7F9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Center(
          child: Icon(Icons.map, size: 30, color: Colors.black38),
        ),
      ),
    );
  }
}

class _FieldNotes extends StatelessWidget {
  const _FieldNotes();

  @override
  Widget build(BuildContext context) {
    return _Block(
      title: "Field Notes",
      child: TextField(
        maxLines: 5,
        decoration: InputDecoration(
          hintText: "Start writing your observations here...",
          filled: true,
          fillColor: const Color(0xFFF6F7F9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class _Block extends StatelessWidget {
  final String? title;
  final Widget? titleRow;
  final Widget child;

  const _Block({this.title, this.titleRow, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (titleRow != null) ...[
            titleRow!,
            const SizedBox(height: 12),
          ] else if (title != null) ...[
            Row(
              children: [
                const Icon(Icons.circle, size: 8, color: Color(0xFF19D34A)),
                const SizedBox(width: 8),
                Text(
                  title!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          child,
        ],
      ),
    );
  }
}
