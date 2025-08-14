final List<Map<String, dynamic>> data = [
  {
    'PaymentRef': 'PAY-123456789',
    'address': '123 Main Street, Anytown, USA',
    'dateTime': '2025-08-12T14:30:00.000', // ISO 8601 string format
    'deliveryFee': 5.50,
    'items': {
      'itemName': 'Cheeseburger',
      'itemQty': 2,
      'price': 8.99,
    },
    'name': 'John Doe',
    'orderId': 1001,
    'phoneNumber': 1234567890,
    'status': 'Processing',
    'vendor': {
      'vendorName': 'Quick Eats',
      'vendorNo': 101,
    }
  },
  {
    'PaymentRef': 'PAY-987654321',
    'address': '456 Oak Avenue, Anytown, USA',
    'dateTime': '2025-08-11T10:15:00.000',
    'deliveryFee': 7.25,
    'items': {
      'itemName': 'Milk',
      'itemQty': 1,
      'price': 4.25,
    },
    'name': 'Jane Smith',
    'orderId': 1002,
    'phoneNumber': 9876543210,
    'status': 'Delivered',
    'vendor': {
      'vendorName': 'Fresh Groceries',
      'vendorNo': 102,
    }
  },
  {
    'PaymentRef': null,
    'address': '789 Pine Lane, Anytown, USA',
    'dateTime': '2025-08-12T13:00:00.000',
    'deliveryFee': 6.00,
    'items': {
      'itemName': 'Bread',
      'itemQty': 2,
      'price': 2.50,
    },
    'name': 'Bob Johnson',
    'orderId': 1003,
    'phoneNumber': 5551234567,
    'status': 'Cancelled',
    'vendor': {
      'vendorName': 'Fresh Groceries',
      'vendorNo': 102,
    }
  }
];
