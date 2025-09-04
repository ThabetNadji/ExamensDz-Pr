import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'CurvePainter.dart';
import 'cardHomeWidgetDark.dart';
import 'package:intl/intl.dart';
import 'contactUs.dart';

class myHomePage2 extends StatefulWidget {
  const myHomePage2({Key key}) : super(key: key);

  @override
  State<myHomePage2> createState() => _myHomePage2State();
}

class _myHomePage2State extends State<myHomePage2> {
  /*NativeAd _ad;
  bool isLoaded = false;

  @override
  void initState() {
    super.initState();
    loadNativeAd();
  }

  ///Important make sure to dispose the ad when disposing the screen
  @override
  void dispose() {
    _ad.dispose();
    super.dispose();
  }

  void loadNativeAd() {
    _ad = NativeAd(
        request: const AdRequest(),

        ///This is a test adUnitId make sure to change it
        adUnitId: 'ca-app-pub-3940256099942544/2247696110',
        factoryId: 'listTile',
        listener: NativeAdListener(onAdLoaded: (ad) {
          setState(() {
            isLoaded = true;
          });
        }, onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('failed to load the ad ${error.message}, ${error.code}');
        }));

    _ad.load();
  }
*/
  contactUs contactUS = new contactUs();
  int estimateTs = DateTime(2022, 06, 02, 00, 00, 00).millisecondsSinceEpoch;
  String now = DateTime.now().year.toString();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        children: [
          Center(
            child: Column(
              children: <Widget>[
                SizedBox(
                  height: 30, //Use of SizedBox
                ),
                Column(
                  children: <Widget>[
                    Container(
                      //height: 30,
                      //width: 675,
                      decoration: BoxDecoration(
                          //color: Colors.green,
                          borderRadius: BorderRadius.circular(5)),
                      child: Column(
                        children: [
                          StreamBuilder(
                              stream: Stream.periodic(
                                  Duration(seconds: 1), (i) => i),
                              builder: (BuildContext context,
                                  AsyncSnapshot<int> snapshot) {
                                DateFormat format = DateFormat("mm:ss");
                                int now = DateTime.now().millisecondsSinceEpoch;
                                Duration remaining =
                                    Duration(milliseconds: estimateTs - now);
                                var dateString =
                                    '${remaining.inHours}:${format.format(DateTime.fromMillisecondsSinceEpoch(remaining.inMilliseconds))}';
                                var dayX = remaining.inHours / 24;
                                var min = remaining.inHours * 60;
                                var sec = min * 60;

                                double day;
                                if (dayX >= 0) {
                                  day = dayX;
                                } else {
                                  day = 0;
                                  min = 0;
                                  sec = 0;
                                  dateString = '0';
                                }
                                //print(dateString);
                                return Container(
                                  decoration: new BoxDecoration(
                                    borderRadius: new BorderRadius.all(
                                        new Radius.circular(10.0)),
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/4.png"),
                                      fit: BoxFit.cover,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.orange,

                                        spreadRadius: 0,
                                        blurRadius: 0,
                                        offset: Offset(
                                            0, 0), // changes position of shadow
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.center,
                                  child: Column(
                                    children: [
                                      Column(
                                        children: [
                                          //remaining

                                          Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .center, //Center Row contents horizontally,
                                            crossAxisAlignment: CrossAxisAlignment
                                                .center, //Center Row contents vertically,
                                            children: [],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .center, //Center Row contents horizontally,
                                            crossAxisAlignment: CrossAxisAlignment
                                                .center, //Center Row contents vertically,
                                            children: [
                                              SizedBox(
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.035,
                                              ),
                                              Text(
                                                  'من جد وجد و من سار على الدرب وصل',
                                                  style: new TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width /
                                                            25,
                                                    //color: Colors.green,
                                                    fontFamily: 'Kufi',
                                                  )),
                                              SizedBox(
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.035,
                                              ),
                                            ],
                                          ),
                                          Text('بالتـــوفـيق لكــل مجـتهــد ',
                                              style: new TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .width /
                                                    25,
                                                // color: Colors.green,
                                                fontFamily: 'Kufi',
                                              )),
                                          SizedBox(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                );
                              }),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20, //Use of SizedBox
                    ),
                    cardHomeWidgetDark(
                        'assets/images/educ_5_re.png',
                        'مواضيع شهادة التعليم الإبتدائى لسٌنوات الماضيه مع التصحيح النموذجي ',
                        '5 eme',
                        'CinqEme',
                        ''),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40, //Use of SizedBox
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width / 1.25,
            height: 5, //Use of SizedBox
            child: CustomPaint(
              painter: CurvePainter(),
            ),
          ),
          /*SizedBox(
            height: MediaQuery.of(context).size.height / 24, //Use of SizedBox
          ),
          Row(
            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  (isLoaded)
                      ? Container(
                          child: AdWidget(
                            ad: _ad,
                          ),
                          alignment: Alignment.center,
                          height: 170,
                        )
                      : Container(child: Text('no ads to load ...')),
                ],
              )
            ],
          ),*/
          SizedBox(
            height: MediaQuery.of(context).size.height / 24, //Use of SizedBox
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(
              children: [
                InkWell(
                    child: Text('قيمنا على متجر التطبيقات',
                        style: TextStyle(
                            fontFamily: 'Kufi',
                            fontSize: MediaQuery.of(context).size.width / 35,
                            fontWeight: FontWeight.bold)),
                    onTap: () => launch(
                        'https://play.google.com/store/apps/details?id=com.Premaire.ExamensDZ')),
                Image(
                  image: const AssetImage('assets/images/rating.png'),
                  height: MediaQuery.of(context).size.height / 7,
                  width: MediaQuery.of(context).size.width / 2,
                ),
              ],
            ),
            Column(
              children: [
                InkWell(
                    child: Text('إكتشف المزيد من تطبيقاتنا',
                        style: TextStyle(
                            fontFamily: 'Kufi',
                            fontSize: MediaQuery.of(context).size.width / 35,
                            fontWeight: FontWeight.bold)),
                    onTap: () => launch(
                        'https://play.google.com/store/apps/dev?id=5349427085100767597&pli=1')),
                Image(
                  image:
                      const AssetImage('assets/images/google-play-badge.png'),
                  height: MediaQuery.of(context).size.height / 7,
                  width: MediaQuery.of(context).size.width / 2.5,
                ),
              ],
            )
          ]),
          SizedBox(
            height: 50, //Use of SizedBox
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width / 1.25,
            height: 5, //Use of SizedBox
            child: CustomPaint(
              size: const Size(200, 3),
              painter: CurvePainter(),
            ),
          ),
          SizedBox(
            height: 20, //Use of SizedBox
          ),
          Center(
              child: Text('$now  ExamensDZ  جميع الحقوق محفوظة    ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontFamily: 'Kufi',
                      fontSize: MediaQuery.of(context).size.height * 0.012,
                      fontWeight: FontWeight.bold)))
        ],
      )),
    );
  }
}
