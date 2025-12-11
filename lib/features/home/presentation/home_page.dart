import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_tmdb/features/home/domain/entities/movie_entity.dart';
import 'package:my_tmdb/features/home/presentation/home_view_model.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      ref.read(homeViewModelProvider.notifier).initMovies();
    });
  }

  @override
  Widget build(BuildContext context) {
    final movie = ref.watch(homeViewModelProvider.select((vm) => vm.movies));
    final moviePosters = movie.take(5).toList();

    return SafeArea(
      child: Scaffold(
        body: NotificationListener<ScrollNotification>(
          onNotification: (scroll) {
            final vm = ref.read(homeViewModelProvider);

            if (vm.hasMore && !vm.isLoading && scroll.metrics.pixels >= scroll.metrics.maxScrollExtent * 0.8) {
              ref.read(homeViewModelProvider.notifier).loadMore(page: vm.currentPage + 1);
            }

            return true;
          },
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                title: Text(
                  'My Movie DB',
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),
              ),
              SliverPersistentHeader(
                delegate: _CustomHeaderDelegate(minHeight: 0, maxHeight: 0.32.sh, movies: moviePosters),
              ),
              if (moviePosters.isNotEmpty)
                SliverToBoxAdapter(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.r),
                    child: Text(
                      'Populars',
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              movies(),
            ],
          ),
        ),
      ),
    );
  }
}

extension WidgetFactory on _HomePageState {
  Widget movies() {
    final movies = ref.watch(homeViewModelProvider.select((vm) => vm.movies));
    final hasMore = ref.watch(homeViewModelProvider.select((vm) => vm.hasMore));

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == movies.length) {
            return hasMore
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : const SizedBox.shrink();
          }

          return Container(
            margin: EdgeInsets.symmetric(vertical: 12.r, horizontal: 16.r),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.r,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.network(movies[index].posterPath, width: 0.3.sw, height: 0.2.sh, fit: BoxFit.fill,
                      loadingBuilder: (ctx, child, loadingProgress) {
                    if (loadingProgress == null) return child;

                    return SizedBox(width: 0.3.sw, height: 0.2.sh, child: Center(child: CircularProgressIndicator()));
                  }),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movies[index].title,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(movies[index].releaseDate),
                      Text(
                        movies[index].overview,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
        childCount: movies.length + 1,
      ),
    );
  }
}

class _CustomHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final List<MovieEntity> movies;

  _CustomHeaderDelegate({required this.minHeight, required this.maxHeight, required this.movies});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return CarouselSlider.builder(
        itemCount: movies.length,
        itemBuilder: (ctx, index, viewIndex) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.network(
              movies[index].posterPath,
              fit: BoxFit.fill,
              loadingBuilder: (ctx, child, loadingProgress) {
                if (loadingProgress == null) return child;

                return SizedBox(width: 0.3.sw, height: 0.2.sh, child: Center(child: CircularProgressIndicator()));
              },
            ),
          );
        },
        options: CarouselOptions(
          height: 0.3.sh,
          enlargeFactor: 0.25,
          viewportFraction: 0.45,
          enlargeCenterPage: true,
          autoPlay: true,
        ));
  }

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => true;
}
