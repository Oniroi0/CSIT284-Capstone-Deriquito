import 'package:flutter/material.dart';
import 'package:capstone_deriquito/colors.dart';
import 'package:capstone_deriquito/models/book.dart';
import 'package:capstone_deriquito/widgets/book_cover.dart';
 
class BookDetailScreen extends StatelessWidget {
  final Book book;
  final int borrowCount;
 
  const BookDetailScreen({
    super.key,
    required this.book,
    required this.borrowCount,
  });
 
  @override
  Widget build(BuildContext context) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
 
    String timesText = 'Borrowed $borrowCount times';
    if (borrowCount == 1) timesText = 'Borrowed 1 time';
    if (borrowCount == 0) timesText = 'Not borrowed yet';
 
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: BookCover(
                  imageUrl: book.imageUrl,
                  width: 160,
                  height: 240,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                book.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'by ${book.author}',
                style: const TextStyle(color: mutedGreen),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: softGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    book.genre.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: bottleGreen,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('Status: ${book.isBorrowed ? 'Borrowed' : 'Available'}'),
              if (book.isBorrowed)
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: softVermilion,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Due ${months[book.dueDate!.month - 1]} ${book.dueDate!.day}',
                    style: const TextStyle(
                      color: vermilion,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text(timesText),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: bone,
                  border: Border.all(color: lineColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: vermilion),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Loan period: 7 days. Please return the book on or before the due date.',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(color: lineColor),
              const SizedBox(height: 8),
              const Text(
                'SYNOPSIS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  color: mutedGreen,
                ),
              ),
              const SizedBox(height: 8),
              Text(book.description, style: const TextStyle(height: 1.5)),
            ],
          ),
        ),
      ),
    );
  }
}