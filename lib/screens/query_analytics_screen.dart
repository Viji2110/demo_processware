import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../blocs/query_analytics_bloc.dart';

class QueryAnalyticsScreen extends StatefulWidget {
  const QueryAnalyticsScreen({super.key});

  @override
  State<QueryAnalyticsScreen> createState() => _QueryAnalyticsScreenState();
}

class _QueryAnalyticsScreenState extends State<QueryAnalyticsScreen> {
  String? _selectedCustomerId;
  String? _selectedUserId;
  DateTime _selectedDate = DateTime.now();
  final List<QueryData> _queryData = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _generateDummyData();
  }

  void _loadInitialData() {
    context.read<QueryAnalyticsBloc>().add(LoadCustomers());
  }

  void _generateDummyData() {
    _queryData.clear();
    _queryData.addAll([
      QueryData(
        user: 'John Doe',
        query: 'How to reset my password?',
        msg: 'I forgot my password and need help resetting it.',
        token: 150,
        status: 'Resolved',
        priority: 'High',
      ),
      QueryData(
        user: 'Jane Smith',
        query: 'Account access issues',
        msg: 'Unable to access my account after recent update.',
        token: 200,
        status: 'In Progress',
        priority: 'Medium',
      ),
      QueryData(
        user: 'Mike Johnson',
        query: 'Payment processing error',
        msg: 'Getting error when trying to process payment.',
        token: 300,
        status: 'Open',
        priority: 'High',
      ),
      QueryData(
        user: 'Sarah Wilson',
        query: 'Feature request',
        msg: 'Would like to request a new feature for mobile app.',
        token: 100,
        status: 'Resolved',
        priority: 'Low',
      ),
    ]);
  }

  void _handleGoButton() {
    // Simulate data refresh
    setState(() {
      _generateDummyData();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data refreshed successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Widget _buildHeader() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Query Analytics',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  return Row(
                    children: [
                      Expanded(
                        child: _buildCustomerDropdown(),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildUserDropdown(),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildDatePicker(),
                      ),
                      const SizedBox(width: 16),
                      SizedBox(
                        width: 100,
                        child: _buildGoButton(),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildCustomerDropdown(),
                      const SizedBox(height: 16),
                      _buildUserDropdown(),
                      const SizedBox(height: 16),
                      _buildDatePicker(),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: _buildGoButton(),
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerDropdown() {
    return BlocBuilder<QueryAnalyticsBloc, QueryAnalyticsState>(
      builder: (context, state) {
        if (state is QueryAnalyticsLoaded) {
          return DropdownButtonFormField<String>(
            value: _selectedCustomerId,
            decoration: const InputDecoration(
              labelText: 'Customer',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.business),
            ),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text('Select Customer'),
              ),
              ...state.customers.map((customer) {
                return DropdownMenuItem<String>(
                  value: customer.id,
                  child: Text(customer.name),
                );
              }),
            ],
            onChanged: (value) {
              setState(() {
                _selectedCustomerId = value;
                _selectedUserId = null;
              });
              if (value != null) {
                context
                    .read<QueryAnalyticsBloc>()
                    .add(CustomerChanged(customerId: value));
              }
            },
          );
        }
        return DropdownButtonFormField<String>(
          value: null,
          decoration: const InputDecoration(
            labelText: 'Customer',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.business),
          ),
          items: const [],
          onChanged: (value) {},
        );
      },
    );
  }

  Widget _buildUserDropdown() {
    return BlocBuilder<QueryAnalyticsBloc, QueryAnalyticsState>(
      builder: (context, state) {
        if (state is QueryAnalyticsLoaded && state.users.isNotEmpty) {
          return DropdownButtonFormField<String>(
            value: _selectedUserId,
            decoration: const InputDecoration(
              labelText: 'User',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text('Select User'),
              ),
              ...state.users.map((user) {
                return DropdownMenuItem<String>(
                  value: user.id,
                  child: Text(user.name),
                );
              }),
            ],
            onChanged: (value) {
              setState(() {
                _selectedUserId = value;
              });
            },
          );
        }
        return DropdownButtonFormField<String>(
          value: null,
          decoration: const InputDecoration(
            labelText: 'User',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person),
          ),
          items: const [],
          onChanged: (value) {},
        );
      },
    );
  }

  Widget _buildDatePicker() {
    return InkWell(
      onTap: () => _selectDate(context),
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: 'Date',
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.calendar_today),
        ),
        child: Text(
          DateFormat('MMM dd, yyyy').format(_selectedDate),
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildGoButton() {
    return ElevatedButton.icon(
      onPressed: _handleGoButton,
      icon: const Icon(Icons.search),
      label: const Text('GO'),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildTable() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: const [
            DataColumn(label: Text('User')),
            DataColumn(label: Text('Query')),
            DataColumn(label: Text('Message')),
            DataColumn(label: Text('Token')),
            DataColumn(label: Text('Status')),
            DataColumn(label: Text('Priority')),
          ],
          rows: _queryData.map((data) {
            return DataRow(
              cells: [
                DataCell(Text(data.user)),
                DataCell(Text(data.query)),
                DataCell(
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 200),
                    child: Text(
                      data.msg,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                DataCell(Text(data.token.toString())),
                DataCell(
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(data.status),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      data.status,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getPriorityColor(data.priority),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      data.priority,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
        return Colors.green;
      case 'in progress':
        return Colors.orange;
      case 'open':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Query Analytics'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/dashboard');
            },
            icon: const Icon(Icons.dashboard),
            tooltip: 'Dashboard',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _buildTable(),
          ),
        ],
      ),
    );
  }
}

class QueryData {
  final String user;
  final String query;
  final String msg;
  final int token;
  final String status;
  final String priority;

  QueryData({
    required this.user,
    required this.query,
    required this.msg,
    required this.token,
    required this.status,
    required this.priority,
  });
}
