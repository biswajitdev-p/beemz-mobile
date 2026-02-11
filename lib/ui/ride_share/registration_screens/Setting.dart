import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dropdown_model_list/dropdown_model_list.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_switch/flutter_switch.dart';
import '../customclasses.dart/customdropdown.dart';
import '../customclasses.dart/customfield.dart';
import 'RideSelection.dart';


class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

// bool istapped = false;
// bool istapped1 = false;
// bool istapped2 = false;
// bool istapped3 = false;
// bool istapped4 = false;
// bool istapped5 = false;
// bool istapped6 = false;
// bool istapped7 = false;
bool buttonstatus = false;
bool isvisible = false;

class _SettingState extends State<Setting> {
  List<String> distance = ["50", "100", "150", "200", "250", "300"];
  String selectedValue = 'select distance';

  DropListModel dropListModel = DropListModel([
    OptionItem(id: "1", title: "50"),
    OptionItem(id: "2", title: "100"),
    OptionItem(id: "3", title: "150"),
    OptionItem(id: "4", title: "200"),
    OptionItem(id: "5", title: "250"),
  ]);
  OptionItem optionItemSelected = OptionItem(title: "select distance");

  alertBox() {
    var mq = MediaQuery.of(context).size;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              insetPadding: EdgeInsets.all(15),
              backgroundColor: Colors.transparent,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      // height: mq.height * 0.3,
                      width: mq.width,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).pop();
                                },
                                child: Container(
                                    height: 20,
                                    width: 20,
                                    margin: EdgeInsets.fromLTRB(0, 10, 20, 0),
                                    child: Icon(
                                      Icons.close,
                                      color: Color.fromRGBO(0, 0, 0, 1),
                                    )),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("set proximity point",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black)),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Container(
                            width: mq.width * 0.8,
                            // color: Colors.amber,
                            child: Text("distance",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Color.fromRGBO(0, 0, 0, 1))),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                       
                            CustomDropdown(items: distance,height: 40, width:  mq.width * 0.8,
                      text: selectedValue,dropheight: 40,),
                        SizedBox(
                            height: 20,
                          ),
                          SizedBox(
                            width: 30,
                          ),
                          Container(
                            // color: Colors.amber,
                            width: mq.width * 0.8,
                            child: Row(
                              children: [
                                Text("custom distance(0-150km)",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: Color.fromRGBO(0, 0, 0, 1))),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: 40,
                            width: mq.width * 0.8,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              // color: Color.fromRGBO(217, 217, 217, 1),
                            ),
                            child: TextFormField(
                              maxLines: 1,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                        color:
                                            Color.fromRGBO(128, 128, 128, 1))),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                        color:
                                            Color.fromRGBO(128, 128, 128, 1))),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                        color:
                                            Color.fromRGBO(128, 128, 128, 1))),
                                disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                        color:
                                            Color.fromRGBO(128, 128, 128, 1))),
                                contentPadding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Container(
                            // height: 50,
                            width: mq.width * 0.8,
                            // color: Colors.amber,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'auto bid',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color.fromRGBO(0, 0, 0, 1)),
                                ),
                                Container(
                                  height: 25,
                                  width: 50,
                                  child: FlutterSwitch(
                                    activeColor: Color.fromRGBO(98, 0, 238, 1),
                                    width: 100.0,
                                    height: 55.0,
                                    valueFontSize: 10.0,
                                    toggleSize: 15.0,
                                    toggleColor: Colors.white,
                                    value: buttonstatus,
                                    borderRadius: 30.0,
                                    // padding: 8.0,
                                    // showOnOff: true,
                                    onToggle: (value) {
                                      setState(() {
                                        buttonstatus = value;
                                      });
                                    },
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          buttonstatus
                              ? Container(
                                  // color: Colors.amber,
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 50,
                                        width: mq.width * 0.85,
                                        // color: Colors.amber,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              margin: EdgeInsets.fromLTRB(
                                                  10, 0, 0, 0),
                                              child: Text(
                                                'select unit',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w400,
                                                    color: Color.fromRGBO(
                                                        0, 0, 0, 1)),
                                              ),
                                            ),
                      CustomDropdown(items: selectdistance,height: 30,width:150,
                      dropheight: 30,
                      text: selecteddistance,),
                                         ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Container(
                                        height: 50,
                                        width: mq.width * 0.85,
                                        // color: Colors.amber,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              margin: EdgeInsets.fromLTRB(
                                                  10, 0, 0, 0),
                                              child: Text(
                                                'select currency',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w400,
                                                    color: Color.fromRGBO(
                                                        0, 0, 0, 1)),
                                              ),
                                            ),
                      CustomDropdown(items: selectcurrency,height: 30,width:mq.width * 0.62,
                      dropheight: 30,
                      text: selectedcurrency,),
                                         ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Container(
                                        width: mq.width * 0.85,
                                        // color: Colors.red,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              margin: EdgeInsets.fromLTRB(
                                                  10, 0, 0, 0),
                                              // color: Colors.amber,
                                              child: Text(
                                                'cost per miles',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w400,
                                                    color: Color.fromRGBO(
                                                        0, 0, 0, 1)),
                                              ),
                                            ),
                                            Container(
                                              // width: 170,
                                              // color: Colors.amber,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Container(
                                                      // color: Colors.red,
                                                      //  margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                                                      child: Text(
                                                    '\$',
                                                    style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: Color.fromRGBO(
                                                            0, 0, 0, 1)),
                                                  )),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Container(
                                                    width: 150,
                                                    height: 30,
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: TextFormField(
                                                      textAlign: TextAlign.end,
                                                      decoration:
                                                          InputDecoration(
                                                        border: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                            borderSide: BorderSide(
                                                                color: Color
                                                                    .fromRGBO(
                                                                        128,
                                                                        128,
                                                                        128,
                                                                        1))),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        disabledBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        contentPadding:
                                                            EdgeInsets.fromLTRB(
                                                                0, 0, 0, 0),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Container(
                                        width: mq.width * 0.85,
                                        // color: Colors.red,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              margin: EdgeInsets.fromLTRB(
                                                  10, 0, 0, 0),
                                              // color: Colors.amber,
                                              child: Text(
                                                'fixed cost per trip',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w400,
                                                    color: Color.fromRGBO(
                                                        0, 0, 0, 1)),
                                              ),
                                            ),
                                            Container(
                                              // width: 170,
                                              // color: Colors.amber,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Container(
                                                      // color: Colors.red,
                                                      //  margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                                                      child: Text('\$',
                                                          style: TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: Color
                                                                  .fromRGBO(
                                                                      0,
                                                                      0,
                                                                      0,
                                                                      1)))),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Container(
                                                    width: 150,
                                                    height: 30,
                                                    child: TextFormField(
                                                      textAlign: TextAlign.end,
                                                      decoration:
                                                          InputDecoration(
                                                        border: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                            borderSide: BorderSide(
                                                                color: Color
                                                                    .fromRGBO(
                                                                        128,
                                                                        128,
                                                                        128,
                                                                        1))),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        disabledBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        contentPadding:
                                                            EdgeInsets.fromLTRB(
                                                                0, 0, 0, 0),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Container(
                                        width: mq.width * 0.85,
                                        // color: Colors.green,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              margin: EdgeInsets.fromLTRB(
                                                  10, 0, 0, 0),
                                              // color: Colors.amber,
                                              child: Text(
                                                'max trip distance',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w400,
                                                    color: Color.fromRGBO(
                                                        0, 0, 0, 1)),
                                              ),
                                            ),
                                            Container(
                                              // width: 185,
                                              // color: Colors.amber,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Container(
                                                      // color: Colors.red,
                                                      //  margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                                                      child: Text(
                                                    'miles',
                                                    style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: Color.fromRGBO(
                                                            0, 0, 0, 1)),
                                                  )),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Container(
                                                    width: 150,
                                                    height: 30,
                                                    child: TextFormField(
                                                      textAlign: TextAlign.end,
                                                      decoration:
                                                          InputDecoration(
                                                        border: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                            borderSide: BorderSide(
                                                                color: Color
                                                                    .fromRGBO(
                                                                        128,
                                                                        128,
                                                                        128,
                                                                        1))),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        disabledBorder:
                                                            OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                borderSide: BorderSide(
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            128,
                                                                            128,
                                                                            128,
                                                                            1))),
                                                        contentPadding:
                                                            EdgeInsets.fromLTRB(
                                                                0, 0, 0, 0),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : SizedBox(),
                          SizedBox(
                            height: 30,
                          ),
                          Container(
                            height: 40,
                            width: 100,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color.fromRGBO(98, 0, 238, 1)),
                            child: Text(
                              "set",
                              style:
                                  TextStyle(fontSize: 15, color: Colors.white),
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  buildpopup() {
    var mq = MediaQuery.of(context).size;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          insetPadding: EdgeInsets.all(15),
          backgroundColor: Colors.transparent,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  // height: mq.height * 0.3,
                  width: mq.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                            child: Container(
                                height: 20,
                                width: 20,
                                margin: EdgeInsets.fromLTRB(0, 10, 20, 0),
                                child: Icon(
                                  Icons.close,
                                  color: Color.fromRGBO(0, 0, 0, 1),
                                )),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("set proximity point",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black)),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        width: mq.width * 0.8,
                        // color: Colors.amber,
                        child: Text("distance",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color.fromRGBO(0, 0, 0, 1))),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      CustomDropdown(items: distance,height: 40,width:  mq.width * 0.8,
                      text: selectedValue,dropheight: 40,),
                   
                    SizedBox(
                        height: 20,
                      ),
                      Container(
                        width: mq.width * 0.8,
                        // color: Colors.amber,
                        child: Text("custom distance(0-150km)",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color.fromRGBO(0, 0, 0, 1))),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        height: 40,
                        width: mq.width * 0.8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          // color: Colors.amber,
                        ),
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Color.fromRGBO(128, 128, 128, 1))),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Color.fromRGBO(128, 128, 128, 1))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Color.fromRGBO(128, 128, 128, 1))),
                            disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Color.fromRGBO(128, 128, 128, 1))),
                            hintText: '',
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                    
                      Container(
                        height: 40,
                        width: 100,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color.fromRGBO(98, 0, 238, 1)),
                        child: Text(
                          "set",
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  List<String> units = ['miles', 'km', 'm']; // Define your dropdown items
  String selectedunitItem = 'miles';

  List<String> currency = [
    'us dollar \$',
    'pound',
    'inr'
  ]; // Define your dropdown items
  String selectedcurrencyItem = 'us dollar \$';

  List<String> selectcurrency = [
    'algerian dinar (dzd) دج',
    'argentine peso (ars)\$',
    'australian dollar (aud)a\$',
    'bahrain dinar (bhd).د.ب',
    'bangladeshi taka(bdt)৳',
    'brazilian real (brl)r\$',
    'brunei ringgit (bnd)b\$',
    'bulgarian lev (bgn) лв',
    'burmese kyat (mmk)ks',
    'cambodian riel (khr)',
    'canadian dollar (cad)c\$',
    'chilean peso (clp) \$',
    'chinese yuan (cny) ¥',
    'colombian peso(cop)col\$',
    'costa ricon colon(crc) ₡',
    'czech crown (czk)Kč',
    'danish krone(dkk)kr',
    'euro (eur) €',
    'egyptian pound (rgp) e£',
    'hong kong dollar(hkd)hk\$',
    'hungarian forint(huf) ft',
    'icelandic krone (isk) isk',
    'indian rupee(inr) ₹',
    'indonesian rupiah(idr) rp',
    'israel new shekel(ils) ₪',
    'jordanian dinar(jod) jod',
    'kazakh tenge(kzt) ₸',
    'kenya shilling(kes)ksh',
    'kuwait dinar(kwd) د.ك',
    'lebanese pound(lbp) ل.ل',
    'macanese pataca(mop) \$',
    'malaysian ringgit(myr)',
    'mexican peso(mxn) rm',
    'moldovan leu(mdl) mdl',
    'moroccan dirham(mad) د.م',
    'nepalese rupees(npr) rs',
    'new taiwan dollar(twd) nt\$',
    'new zealand dollar(nzd)nz\$',
    'norwegian krone(nok) kr',
    'pakistani rupee(pkr) rs',
    'philippine peso(php)₱',
    'polish zloty(pln)zł',
    'pound sterling(gbp) £',
    'qatari riyal(qar)qr',
    'romanian leu(ron)ron',
    'russian ruble(rub)₽',
    'saudi riyal(sar)sar',
    'singapore dollar(sgd)s\$',
    'south african rand(zar) r',
    'sri lanka rupee(lkr)₨',
    'syrian pound(syp)ls',
    'swedish krona(sek)kr',
    'swiss franc(chf) ₣',
    'tanzania shilling(tzs)tzs',
    'thai baht(thb)฿',
    'tunisian dinar(tnd)د.ت',
    'turkish lira(try) ₺',
    'uae dirham(aed) د.إ',
    'united kingdom (Uk) £',
    'uganda shilling(ugx) ush',
    'ukrainian hryvna (uah) ₴',
    'us dollar (usd) \$',
    'uzbekistani som(uzs) лв',
    'viet-names dong(vnd) ₫',
    'won (krw) ₩',
    'zambian kwacha(zmw) zk'
  ];
  String selectedcurrency = 'us dollar (usd) \$';

  List<String> dropdownPackageItems = [
    'centimeters',
    'meters',
    'inches',
    'yards'
  ]; // Define your dropdown items
  String selectedDropdownPackageItem = 'centimeters';

  List<String> dropdownWeightItems = [
    'pounds',
    'kilograms'
  ]; // Define your dropdown items
  String selectedDropdownWeightItem = 'pounds';

  final List<String> selectdistance = [
    'miles',
    'kilometers',
  ];

  String? selecteddistance = 'miles';

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'settings',
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(255, 255, 255, 1),
              fontFamily: 'Inter'),
        ),
        foregroundColor: Colors.white,
        backgroundColor: Color.fromRGBO(98, 0, 238, 1),
        iconTheme: IconThemeData(color: Colors.white), // Set back button color
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                buildpopup();
              },
              child: Container(
                height: mq.height * 0.08,
                width: mq.width,
                child: ListTile(
                  leading: ImageIcon(
                    AssetImage("assets/passenger_prox.png"),
                    size: 25,
                    color: Color(0xFF6200EE),
                  ),
                  title: Text(
                    'passenger proximity setting',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color.fromRGBO(0, 0, 0, 1),
                        fontFamily: 'Inter'),
                  ),
                  subtitle: Text(
                    'set proximity setting as a passenger',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: Color.fromRGBO(137, 137, 137, 1),
                        fontFamily: 'Inter'),
                  ),
                ),
              ),
            ),
            Container(
                height: 10,
                width: mq.width * 0.92,
                // color: Colors.amber,
                child: Divider(
                  color: Color.fromRGBO(187, 187, 187, 1),
                )),
            GestureDetector(
              onTap: () {
                alertBox();
              },
              child: Container(
                height: mq.height * 0.08,
                width: mq.width * 1,
                // color: Colors.amber,
                child: ListTile(
                  leading: ImageIcon(
                    AssetImage("assets/passenger_prox.png"),
                    size: 25,
                  ),
                  title: Text(
                    'operator proximity setting',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color.fromRGBO(142, 142, 142, 1),
                        fontFamily: 'Inter'),
                  ),
                  subtitle: Text(
                    'set proximity setting as an operator',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: Color.fromRGBO(137, 137, 137, 1),
                        fontFamily: 'Inter'),
                  ),
                  trailing: Text(
                    'disabled',
                    style: TextStyle(
                      color: Color.fromRGBO(98, 0, 238, 1),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Container(
                height: 10,
                width: mq.width * 0.92,
                // color: Colors.amber,
                child: Divider(
                  color: Color.fromRGBO(187, 187, 187, 1),
                )),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Text(
                  'select distance unit',
                  style: TextStyle(
                    color: Color.fromRGBO(0, 0, 0, 1),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            CustomField(
              items: selectdistance,
              height: 30,
              width: 160,
              title: 'distance',
              subtitle: "select kilometer or miles for distance",
              dropdowntext: selecteddistance,
              leading: AssetImage('assets/unit_icon.png'),
            ),
            Container(
                height: 10,
                width: mq.width * 0.92,
                // color: Colors.amber,
                child: Divider(
                  color: Color.fromRGBO(187, 187, 187, 1),
                )),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Text(
                  'select currency',
                  style: TextStyle(
                    color: Color.fromRGBO(0, 0, 0, 1),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            CustomField(
              items: selectcurrency,
              height: 30,
              width: mq.width * 0.62,
              title: 'currency',
              subtitle: "choose your country's currency",
              dropdowntext: selectedcurrency,
              leading: AssetImage('assets/currency_icon.png'),
            ),
            Container(
                height: 10,
                width: mq.width * 0.92,
                // color: Colors.amber,
                child: Divider(
                  color: Color.fromRGBO(187, 187, 187, 1),
                )),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Text(
                  'space for packages',
                  style: TextStyle(
                    color: Color.fromRGBO(0, 0, 0, 1),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            CustomField(
              items: dropdownPackageItems,
              height: 30,
              width: 160,
              title: 'unit',
              subtitle: "package dimension unit",
              dropdowntext: selectedDropdownPackageItem,
              leading: AssetImage('assets/package_icon.png'),
            ),
            Container(
                height: 10,
                width: mq.width * 0.92,
                // color: Colors.amber,
                child: Divider(
                  color: Color.fromRGBO(187, 187, 187, 1),
                )),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Text(
                  'select weight unit',
                  style: TextStyle(
                    color: Color.fromRGBO(0, 0, 0, 1),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 0,
            ),
            CustomField(
              items: dropdownWeightItems,
              height: 30,
              width: 160,
              title: 'weight',
              subtitle: 'select kilograms or pounds',
              dropdowntext: selectedDropdownWeightItem,
              leading: AssetImage('assets/package_icon.png'),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RideSelection(),
                        ));
                  },
                  child: Container(
                    height: 50,
                    width: mq.width * 0.5,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromRGBO(98, 0, 238, 1),
                    ),
                    child: Text(
                      'save',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(255, 255, 255, 1)),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
