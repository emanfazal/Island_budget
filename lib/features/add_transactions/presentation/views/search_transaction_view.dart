import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/common/widgets/transaction_tile.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/presentation/providers/search_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class SearchTransactionView extends StatefulWidget {
  const SearchTransactionView({super.key});

  @override
  State<SearchTransactionView> createState() => _SearchTransactionViewState();
}

class _SearchTransactionViewState extends State<SearchTransactionView>
    with TickerProviderStateMixin {
  final FocusNode searchFocusNode = FocusNode();
  final TextEditingController searchController = TextEditingController();

  Future<List<TransactionModel>>? _searchFuture;
  String _lastQuery = '';

  @override
  void initState() {
    super.initState();

    // Auto focus after slight delay
    Future.delayed(const Duration(milliseconds: 100), () {
      searchFocusNode.requestFocus();
    });

    searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final newQuery = searchController.text.trim();

    if (newQuery.isNotEmpty) {
      // Only fetch if prefix actually changed
      if (newQuery != _lastQuery) {
        _lastQuery = newQuery;

        final provider = context.read<SearchTransactionProvider>();
        _searchFuture = provider.getSearchedTransactions(
          context: context,
          query: newQuery,
        );
        setState(() {});
      }
    } else {
      // Even for length < 2, update last query and clear results
      _lastQuery = newQuery;
      _searchFuture = null;
      setState(() {});
    }
  }

  @override
  void dispose() {
    searchFocusNode.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Scaffold(
      backgroundColor: theme.secondaryBackground,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: theme.primaryText,
              size: 22.r,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.searchTransaction,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // ✅ Search field
          Container(
            height: 50.h,
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10.r,
                  offset: Offset(4.r, 4.r),
                ),
              ],
            ),
            child: CustomTextFormField(
              keyboardType: TextInputType.text,
              controller: searchController,
              focusNode: searchFocusNode,
              hintText: AppLocalizations.of(context)!.search,
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
              ),
            ),
          ),

          // ✅ Results section
          if (_searchFuture != null)
            Expanded(
              child: FutureBuilder<List<TransactionModel>>(
                future: _searchFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: Transform.scale(
                        scale: 0.8,
                        child: CircularProgressIndicator(
                          color: theme.primary,
                        ),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: AppText(text: snapshot.error.toString()),
                    );
                  }

                  final data = snapshot.data ?? [];
                  if (data.isEmpty) {
                    return Center(
                        child: AppText(
                      text: AppLocalizations.of(context)!.noResultsFound,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.secondaryText,
                    ));
                  }

                  return SingleChildScrollView(
                    padding:
                        EdgeInsets.symmetric(horizontal: 32.w, vertical: 10.h),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5.0),
                          child: TransactionTile(transaction: data[index]),
                        );
                      },
                    ),
                  );
                },
              ),
            )
          else
            Expanded(
              child: Center(
                  child: AppText(
                text: AppLocalizations.of(context)!.searchForTransactions,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: theme.secondaryText,
              )),
            ),
        ],
      ),
    );
  }
}
