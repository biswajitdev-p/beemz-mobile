part of 'live_view.dart';

class LiveProvider extends BaseProvider{
  LiveProvider(BuildContext context):super(context);

  void share(){
    Share.share("demo share");
  }

}