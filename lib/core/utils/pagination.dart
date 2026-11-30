class PageRequest {
  final int page;
  final int pageSize;

  const PageRequest({this.page = 1, this.pageSize = 20})
    : assert(page > 0),
      assert(pageSize > 0);

  Map<String, Object?> toQueryParameters() => {
    'page': page,
    'pageSize': pageSize,
  };

  PageRequest nextPage() => PageRequest(page: page + 1, pageSize: pageSize);

  PageRequest firstPage() => PageRequest(pageSize: pageSize);
}

class PageResult<T> {
  final List<T> items;
  final int page;
  final bool hasMore;
  final int? totalCount;

  const PageResult({
    required this.items,
    required this.page,
    required this.hasMore,
    this.totalCount,
  });
}
