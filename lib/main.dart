import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Main entry point of the application
void main() {
  runApp(const DynamicListApp());
}

// Root widget of the application
class DynamicListApp extends StatelessWidget {
  const DynamicListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dynamic List App - JSON',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const MessageListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Model class to represent a message item
// This class is used to parse JSON data into Dart objects
class Message {
  final String senderName;
  final String messagePreview;
  final String timestamp;

  Message({
    required this.senderName,
    required this.messagePreview,
    required this.timestamp,
  });

  // Factory constructor to create Message object from JSON
  // This is used when reading data from the JSON file
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      senderName: json['senderName'] as String,
      messagePreview: json['messagePreview'] as String,
      timestamp: json['timestamp'] as String,
    );
  }
}

// Screen that displays the list of messages loaded from JSON file
class MessageListScreen extends StatefulWidget {
  const MessageListScreen({super.key});

  @override
  State<MessageListScreen> createState() => _MessageListScreenState();
}

class _MessageListScreenState extends State<MessageListScreen> {
  // List to store messages loaded from JSON file
  List<Message> messages = [];
  
  // Boolean to track loading state
  bool isLoading = true;
  
  // String to store any error messages
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    // Load messages from JSON file when the screen is initialized
    loadMessagesFromJson();
  }

  // Function to read and parse JSON file
  // This function loads the messages.json file from the assets folder
  Future<void> loadMessagesFromJson() async {
    try {
      // Read the JSON file from assets
      // rootBundle.loadString reads the file content as a string
      final String response = await rootBundle.loadString('assets/messages.json');
      
      // Parse the JSON string into a Dart object
      // jsonDecode converts the JSON string into a List of Maps
      final List<dynamic> data = jsonDecode(response) as List<dynamic>;
      
      // Convert each JSON object into a Message object
      // map() transforms each element, and Message.fromJson() creates Message instances
      final List<Message> loadedMessages = data
          .map((json) => Message.fromJson(json as Map<String, dynamic>))
          .toList();
      
      // Update the state with loaded messages
      setState(() {
        messages = loadedMessages;
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      // Handle any errors that occur during file reading or parsing
      setState(() {
        isLoading = false;
        errorMessage = 'Error loading messages: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with title - styled like an email/chat app
      appBar: AppBar(
        title: const Text(
          'Messages (JSON)',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 2,
      ),
      // Body: Show loading indicator, error message, or list of messages
      body: _buildBody(),
    );
  }

  // Helper method to build the body based on current state
  Widget _buildBody() {
    // Show loading indicator while reading JSON file
    if (isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text(
              'Loading messages from JSON...',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      );
    }
    
    // Show error message if loading failed
    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: const TextStyle(fontSize: 16, color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: loadMessagesFromJson,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    
    // Show empty state if no messages loaded
    if (messages.isEmpty) {
      return const Center(
        child: Text(
          'No messages found',
          style: TextStyle(fontSize: 16),
        ),
      );
    }
    
    // Show list of messages using ListView.builder
    // ListView.builder efficiently builds only visible items
    return ListView.builder(
      // itemCount: Specifies the total number of items in the list
      // This tells ListView.builder how many items to create
      itemCount: messages.length,
      // itemBuilder: This callback is called for each item in the list
      // It receives the BuildContext and the index of the current item
      itemBuilder: (context, index) {
        // Get the message object at the current index from the loaded list
        final message = messages[index];
        
        // Return a Card widget wrapped around ListTile for better visual appearance
        // This creates an email/chat-like list item
        return Card(
          // Add margin around each card for spacing
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          // Add elevation for depth/shadow effect
          elevation: 1,
          // Make the card clickable with InkWell for ripple effect
          child: InkWell(
            // onTap: Handle tap event on the list item
            // When user taps on any message item, this function is called
            onTap: () {
              // IMPLEMENTATION: Show SnackBar when user clicks/taps on an item
              // SnackBar is a Material Design component that displays a brief message
              // at the bottom of the screen (or floating above content)
              
              // First, hide any existing SnackBar to avoid stacking
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              
              // Show the new SnackBar with the tapped item's information
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  // Content: Display message in format "Tapped: <sender name>"
                  // This shows which item the user clicked
                  content: Row(
                    children: [
                      // Icon to make it more visually appealing
                      const Icon(
                        Icons.info_outline,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      // Text displaying the sender name
                      Expanded(
                        child: Text(
                          'Tapped: ${message.senderName}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Duration: How long the SnackBar stays visible (3 seconds)
                  // This gives user enough time to read the message
                  duration: const Duration(seconds: 3),
                  // Behavior: Floating style makes it appear above the content
                  // This prevents it from being hidden behind other widgets
                  behavior: SnackBarBehavior.floating,
                  // Background color: Use theme primary color for consistency
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  // Margin: Add spacing from screen edges for floating style
                  margin: const EdgeInsets.all(16),
                  // Shape: Rounded corners for modern look
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  // Action button: Allows user to dismiss the SnackBar manually
                  action: SnackBarAction(
                    label: 'OK',
                    textColor: Colors.white,
                    onPressed: () {
                      // Dismiss the SnackBar when user taps OK
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    },
                  ),
                ),
              );
            },
            // ListTile: Material Design component for list items
            // Perfect for displaying email/chat-like messages
            child: ListTile(
              // Leading widget: Circle avatar showing first letter of sender name
              // This is a common pattern in email and chat apps
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(
                  // Display the first letter of the sender's name in uppercase
                  message.senderName[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              // Title: Sender name - displayed in bold
              // This is the main identifier for each message
              title: Text(
                message.senderName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              // Subtitle: Message preview - shows a snippet of the message
              // Similar to how email apps show message previews
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  message.messagePreview,
                  // maxLines: Limit to 2 lines for consistent list appearance
                  maxLines: 2,
                  // overflow: Show ellipsis (...) if text is too long
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                  ),
                ),
              ),
              // Trailing widget: Timestamp - shows when the message was received
              // Positioned on the right side of the list item
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    message.timestamp,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              // Content padding: Add spacing inside the list item
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        );
      },
    );
  }
}
