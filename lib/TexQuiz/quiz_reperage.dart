import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import "package:flutter_tex/flutter_tex.dart";

import '../ListeChapitres.dart';

class TexQuiz {
  final String statement;
  final List<QuizOption> options;
  final String correctOptionId;

  TexQuiz({required this.statement, required this.options, required this.correctOptionId});
}

class QuizOption {
  final String id;
  final String option;
  QuizOption(this.id, this.option);
}

class Reperage extends StatefulWidget {
  final TeXViewRenderingEngine renderingEngine;

  Reperage({this.renderingEngine = const TeXViewRenderingEngine.katex()});

  @override
  _ReperageState createState() => _ReperageState();
}

class _ReperageState extends State<Reperage> {
  @override
  void initState() {
    starttimer();
    super.initState();
  }

  @override
  void dispose() {
   marks = 0;
    i = 1;
    super.dispose(); // This will free the memory space allocated to the page
  }


  int currentQuizIndex = 0;
  late String selectedOptionId;
  bool isReset = false;
  Color colortoshow = Colors.blue;
  Color right = Colors.green;
  Color wrong = Colors.red;
  Color colortoshowb = Colors.blue;
  Color rightb = Colors.green;
  Color wrongb = Colors.red;
  Color colortoshowt = Colors.blue;
  Color rightt = Colors.green;
  Color wrongt = Colors.red;
  static int marks = 0;
  static int i = 1;
  int timer = 60;
  String showtimer = "60";



  void starttimer() async {
    const onesec = Duration(seconds: 1);
    Timer.periodic(onesec, (Timer t) {
      setState(() {
        if (timer < 1) {
          t.cancel();
          nextquestion();
        } else if (canceltimer == true) {
          t.cancel();
        } else {
          timer = timer - 1;
        }
        showtimer = timer.toString();
      });
    });
  }



  void nextquestion() {
    canceltimer = false;
    timer = 60;
    setState(() {
      if (currentQuizIndex != quizList.length - 1) {
        currentQuizIndex++;
      } else
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FinQuizScreen()),
        );
    });
    starttimer();
  }

  bool canceltimer = false;

  List<TexQuiz> quizList = [
    TexQuiz(
      statement:
      r"""<h4>Un repère d'une droite \(\mathscr{D}\)  est la donnée  d'un point</h4>""",
      options: [
        QuizOption("id_1", r"""   <h4> et d'un vecteur   de \(\mathscr{D}\) </h4>"""),
        // <div style="width: 30px; height: 30px; border-radius: 30%;  border:1px solid blue; line-height: 30px;text-align: center; color:#0000FF; background-color:white;"><span>A</span> </div>
        QuizOption(
          "id_2",
          r""" <h4> et d'un vecteur non nul</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  et d'un vecteur non nul  de \(\mathscr{D}\) </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h5>Le plan est muni d'un repère.<br> Soit  \(A(1, 1)\) et \(B(-1, -1)\).<br>  Le barycentre  \(G\) de  \((A, 1)\) et \((B, -3)\) a pour coordonnées</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \((-2 , \; 2)\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \((-2 , \; -2)\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \((2 , \; -2)\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r"""<h5>Soit \(A (4; \; -3)\) un point. <br> Soit un point \(M (x; \; y)\) dans le repère  \( ( O\; ; \; \overrightarrow{i}, \overrightarrow{j}) \) et \(M(X; \; Y)\) dans le repère \( (A \; ; \; \overrightarrow{i}, \overrightarrow{j}) \). On a les relations suivantes:</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(x=X-4 \; \)  et \(\; y=Y+3 \)  </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(X=x+4 \; \)  et \(\;Y=y-3 \)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(X=x-4\;  \)  et \(\; Y=y+3 \) </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r"""<h4>Le déterminant des vecteurs \(\begin{pmatrix}
    -1 \\
    -3 
  \end{pmatrix}\)et \(\begin{pmatrix}
    -2 \\
    1 
  \end{pmatrix}\) est égal à :</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(-2\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(4\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(-7\) </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h5>  Le système <br>\(\begin{cases}
x=-t \\
y=3\qquad (t\in\R)
\end{cases}\) <br> représente la droite passant par  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\begin{pmatrix}
    -1\\
    3 
  \end{pmatrix}\) et de vcteur directeur \(\small \begin{pmatrix}
    1 \\
    1 
  \end{pmatrix}\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(\begin{pmatrix}
    0\\
    3 
  \end{pmatrix}\) et de vcteur directeur \(\small\begin{pmatrix}
    -1 \\
    0 
  \end{pmatrix}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(\begin{pmatrix}
    0\\
    3 
  \end{pmatrix}\) et de vcteur directeur \(\small \begin{pmatrix}
    1 \\
    3 
  \end{pmatrix}\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r"""<h4> La droite d'équation :<br>  \(2x+y+2=0\) <br> a pour équation réduite </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(y=-2x-2\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(y=2x+2\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(y=2x-2\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r""" <h5> La droite d'équation:<br>  \(2x+y+2=0\) <br> a pour  représentation paramétrique  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(x=1+2t \;  \text{et} \; y=2-t ,\; t\in\R\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(x=-t \;  \text{et} \; y=2+2t ,\; t\in\R\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(x=-1-t \;  \text{et} \; y=2t ,\; t\in\R\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r"""<h5> La droite de représentation paramétrique <br> \(\begin{cases}
x=1+t \\
y=t\qquad (t\in\R)
\end{cases}\)<br>  a pour équation  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(y=x-1\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(y=x+1\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(y=x\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r"""<h5> Laquelle des droites passe par \(A(1 ; -2)\) et est parallèle à <br> \(x-y+2=0\) ? </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\(2x-y-4=0\)  </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(2x-2y-5=0\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(3x-3y+6=0\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h5>La droite \((d)\)  passant  par \(A(1\, ;\, 3)\) et de   coefficient directeur 2 a pour équation: </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(y=2x+3\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(y=2x+1\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(y=2x+2\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h5>Le plan est muni d'un repère.<br> Pour quelles valeurs de  \(m\) les vecteurs  \(\overrightarrow{u}\begin{pmatrix}
    1\\
    -m 
  \end{pmatrix}\)  et \(\overrightarrow{v}\begin{pmatrix}
    m\\
    -4 
  \end{pmatrix}\) sont-ils  colinéaires ?  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(m=-2\; \)  ou  \( \; m=2 \) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(m=-1\; \)  ou  \( \; m=1\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(m=-3\; \)  ou  \( \; m=3 \)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r""" <h4> Un vecteur directeur de la droite  d'équation:<br>  \(y=-\dfrac{2}{3}x+\dfrac{5}{3}\)  est </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\overrightarrow{u} (-3\; , \; 2)\)   </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(\overrightarrow{u} (3\; , \; 2)\)  </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(\overrightarrow{u} (2\; , \; -3)\)  </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r""" <h5>  Soit un réel \(m\) et la droite \((D)\) dont une équation est : <br> \(mx + y + 3 = 0\). Pour quelle(s)  valeur(s)  de  \(m\), \((D)\)  est-elle parallèle à l'axe des abscisses?</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   \(m\in\R\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   \(m=1\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(m=0\) </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r""" <h5>  Les  deux droites suivantes<br>  <br>\(\small\begin{cases}
x=-t \\
y=1+3t\qquad 
\end{cases} \; \text{et} \;  \begin{cases}
x=2-2t \\
y=3+t\qquad 
\end{cases}\)  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   sont parallèles.</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  sont sécantes</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> sont perpendiculaires  </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h5>  \((\overrightarrow{i}; \; \overrightarrow{j})\) est une base. Pour quelle(s) valeur(s) du réel  \(a\) les vecteurs: <br>\(\overrightarrow{u}=\overrightarrow{i}+a\overrightarrow{j}\; ;\;\overrightarrow{v}=a\overrightarrow{i}+\overrightarrow{j}\) <br> forment -ils une base? </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(a\in\R\boldsymbol{\setminus} \left\{ -1\; ,\; 1\right\}\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(a=- 1\; \) ou \(\; a=1\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(a\in \R\) </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        shape: CustomShapeBorder(),
        title: Text("Repérage cartésien"),
        automaticallyImplyLeading: false,
      ),
      backgroundColor: Colors.white,
      body: ListView(
        // physics: ScrollPhysics(),
        physics: const NeverScrollableScrollPhysics(),
        children: <Widget>[
          Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Container(
                    child: Text(
                      showtimer,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    child: Text(
                      '${currentQuizIndex + 1}/${quizList.length}',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
              ]),
          TeXView(
            child: TeXViewColumn(children: [
              TeXViewDocument(
                quizList[currentQuizIndex].statement,
                style: TeXViewStyle(
                  textAlign: TeXViewTextAlign.justify,
                  contentColor: Colors.black,
                  fontStyle: TeXViewFontStyle(
                      fontSize: 20, fontWeight: TeXViewFontWeight.bold),
                  // width: 290,
                  height: 130,
                  margin: TeXViewMargin.only(
                      left: 10, top: 30, right: 10, bottom: 10),
                  padding: TeXViewPadding.only(
                      left: 10, top: 50, right: 10, bottom: 10),
                  //  borderRadius: TeXViewBorderRadius.all(10),
                  border: TeXViewBorder.all(
                    TeXViewBorderDecoration(
                        borderColor: Colors.blue,
                        borderStyle: TeXViewBorderStyle.groove,
                        borderWidth: 7),
                  ),
                  backgroundColor: Colors.lime[50],
                ),
              ),
              TeXViewInkWell(
                child: TeXViewDocument(
                    quizList[currentQuizIndex].options[0].option),
                id: 'id_1',
                onTap: (id) {
                  this.selectedOptionId = id;
                  if (selectedOptionId != null) {
                    if (quizList[currentQuizIndex].options[2].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[2].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowt = rightt),
                      );
                      wrong = Colors.red;
                      wrongb = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[1].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[1].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowb = rightb),
                      );
                      wrongt = Colors.blue;
                      wrong = Colors.red;
                    } else if (quizList[currentQuizIndex].options[0].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshowb != wrong &&
                        colortoshowt != wrongt) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[0].option,
                        style:
                        TeXViewStyle(backgroundColor: colortoshow = right),
                      );
                      wrongt = Colors.blue;
                      wrongb = Colors.blue;
                    }
                  }
                  setState(() {
                    canceltimer = true;
                    if (selectedOptionId ==
                        quizList[currentQuizIndex].correctOptionId) {
                      colortoshow = right;
                    } else
                      colortoshow = wrong;
                  });
                },
                style: TeXViewStyle(
                    height: 30,
                    margin: TeXViewMargin.only(
                        left: 10, top: 10, right: 10, bottom: 1),
                    textAlign: TeXViewTextAlign.center,
                    borderRadius: TeXViewBorderRadius.all(10),
                    border: TeXViewBorder.all(
                        TeXViewBorderDecoration(borderWidth: 3)),
                    contentColor: Colors.white,
                    backgroundColor: colortoshow,
                    fontStyle:
                    TeXViewFontStyle(fontWeight: TeXViewFontWeight.bold),
                    padding: TeXViewPadding.all(10)),
              ),
              TeXViewInkWell(
                child: TeXViewDocument(
                    quizList[currentQuizIndex].options[1].option),
                id: 'id_2',
                onTap: (id) {
                  this.selectedOptionId = id;
                  if (selectedOptionId != null) {
                    if (quizList[currentQuizIndex].options[2].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[2].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowt = rightt),
                      );
                      wrong = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[1].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshowt != wrongt) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[1].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowb = rightb),
                      );
                      wrong = Colors.blue;
                      wrongt = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[0].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshowt != wrongt) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[0].option,
                        style:
                        TeXViewStyle(backgroundColor: colortoshow = right),
                      );
                      wrongt = Colors.blue;
                    }
                  }
                  setState(() {
                    canceltimer = true;
                    if (selectedOptionId ==
                        quizList[currentQuizIndex].correctOptionId) {
                      colortoshowb = rightb;
                    } else
                      colortoshowb = wrongb;
                  });
                },
                style: TeXViewStyle(
                    height: 30,
                    margin: TeXViewMargin.only(
                        left: 10, top: 10, right: 10, bottom: 1),
                    textAlign: TeXViewTextAlign.center,
                    borderRadius: TeXViewBorderRadius.all(10),
                    border: TeXViewBorder.all(
                        TeXViewBorderDecoration(borderWidth: 3)),
                    contentColor: Colors.white,
                    backgroundColor: colortoshowb,
                    fontStyle:
                    TeXViewFontStyle(fontWeight: TeXViewFontWeight.bold),
                    padding: TeXViewPadding.all(10)),
              ),
              TeXViewInkWell(
                child: TeXViewDocument(
                    quizList[currentQuizIndex].options[2].option),
                id: 'id_3',
                onTap: (id) {
                  this.selectedOptionId = id;
                  if (selectedOptionId != null) {
                    if (quizList[currentQuizIndex].options[2].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[2].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowt = rightt),
                      );
                      wrong = Colors.blue;
                      wrongb = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[1].id ==
                        quizList[currentQuizIndex].correctOptionId) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[1].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowb = rightb),
                      );
                      wrong = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[0].id ==
                        quizList[currentQuizIndex].correctOptionId &&
                        colortoshowb != wrongb) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[0].option,
                        style:
                        TeXViewStyle(backgroundColor: colortoshow = right),
                      );
                      wrongb = Colors.blue;
                    }
                  }
                  setState(() {
                    canceltimer = true;
                    if (selectedOptionId ==
                        quizList[currentQuizIndex].correctOptionId) {
                      colortoshowt = rightt;
                    } else
                      colortoshowt = wrongt;
                  });
                },
                style: TeXViewStyle(
                    height: 30,
                    margin: TeXViewMargin.only(
                        left: 10, top: 10, right: 10, bottom: 1),
                    textAlign: TeXViewTextAlign.center,
                    borderRadius: TeXViewBorderRadius.all(10),
                    border: TeXViewBorder.all(
                        TeXViewBorderDecoration(borderWidth: 3)),
                    contentColor: Colors.white,
                    backgroundColor: colortoshowt,
                    fontStyle:
                    TeXViewFontStyle(fontWeight: TeXViewFontWeight.bold),
                    padding: TeXViewPadding.all(10)),
              ),
            ]),
            style: TeXViewStyle(
              margin: TeXViewMargin.all(5),
              padding: TeXViewPadding.all(5),
              backgroundColor: Colors.white,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  // ignore: deprecated_member_use
                  child: RaisedButton(
                    color: Colors.blue,
                    onPressed: () {
                      setState(() {
                        if (selectedOptionId == null &&
                            currentQuizIndex != quizList.length - 1) {
                          currentQuizIndex++;
                          i = i + 1;
                          canceltimer = false;
                          timer = 60;
                          // starttimer();
                        } else if (selectedOptionId != null &&
                            currentQuizIndex != quizList.length - 1) {
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FinQuizScreen()),
                          );
                          canceltimer = true;
                        }
                      });
                    },
                    child: Text(
                      "Passer",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  // ignore: deprecated_member_use
                  child: RaisedButton(
                    color: Colors.blue,
                    onPressed: () {
                      setState(() {

                          if (selectedOptionId ==
                              quizList[currentQuizIndex].correctOptionId &&
                              currentQuizIndex != quizList.length - 1) {

                            currentQuizIndex++;
                            marks += 1;
                            colortoshow = Colors.blue;
                            colortoshowb = Colors.blue;
                            colortoshowt = Colors.blue;
                            wrong = Colors.red;
                            wrongb = Colors.red;
                            wrongt = Colors.red;
                            canceltimer = false;
                            timer = 60;
                            starttimer();
                          } else if (selectedOptionId !=
                              quizList[currentQuizIndex].correctOptionId &&
                              currentQuizIndex != quizList.length - 1) {

                            currentQuizIndex++;
                            colortoshow = Colors.blue;
                            colortoshowb = Colors.blue;
                            colortoshowt = Colors.blue;
                            wrong = Colors.red;
                            wrongb = Colors.red;
                            wrongt = Colors.red;
                            canceltimer = false;
                            timer = 60;
                            starttimer();
                          } else
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FinQuizScreen()),
                            );

                          isReset = false;
                      });
                    },
                    child: Row(
                      children: [
                        SizedBox(
                          width: 40,
                        ),
                        Text(
                          "Suivant",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
// void colorCorrectAnswer (String correctOptionId) {
//TeXViewDocument(
// quizList[currentQuizIndex].correctOptionId,
//  style: TeXViewStyle(backgroundColor: Colors.green),
// );
//}
}

class FinQuizScreen extends StatelessWidget {
  FinQuizScreen({Key ? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var score = _ReperageState.marks;
    var sauts = _ReperageState.i ;
    void Reset() {
      _ReperageState.marks = 0;
      _ReperageState.i = 0;
    }

    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                "Quiz : Repérage cartésien",
                textAlign: TextAlign.center,
              ),
              backgroundColor: Colors.blue,
              automaticallyImplyLeading: false,
              centerTitle: true,
              actions: <Widget>[
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => SystemNavigator.pop(),
                ),
              ],
            ),
            body: Center(
                child: Column(
                  children: [
                    Container(
                      width: 300.00,
                      margin: const EdgeInsets.all(15.0),
                      padding: const EdgeInsets.all(3.0),
                      child: Text(
                        "Résultat",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 35.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.red),
                      ),
                    ),
                    Container(
                      width: 300.00,
                      margin: const EdgeInsets.all(15.0),
                      padding: const EdgeInsets.all(3.0),
                      child: Text(
                        "Votre score ",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 35.0,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      width: 300.00,
                      margin: const EdgeInsets.all(10.0),
                      padding: const EdgeInsets.all(3.0),
                      child: Text(
                        "$score/15 ",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      width: 300.00,
                      margin: const EdgeInsets.all(10.0),
                      padding: const EdgeInsets.all(3.0),
                      child: Text(
                        "Vous avez sauté  $sauts question(s) ",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Container(
                      width: 300.00,
                      margin: const EdgeInsets.all(15.0),
                      padding: const EdgeInsets.all(3.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue, width: 5),
                        borderRadius: BorderRadius.all(
                            Radius.circular(15.0)), // set rounded corner radius
                        // make rounded corner of border
                      ),
                      child: InkWell(
                        onTap: () {
                          Reset();
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Reperage()));
                        },
                        child: Text(
                          "Recommencer ",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 25.0),
                        ),
                      ),
                    ),
                    Container(
                      width: 300.00,
                      margin: const EdgeInsets.all(15.0),
                      padding: const EdgeInsets.all(3.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue, width: 5),
                        borderRadius: BorderRadius.all(
                            Radius.circular(15.0)), // set rounded corner radius
                        // make rounded corner of border
                      ),
                      child: InkWell(
                        onTap: () {
                          Reset();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ListeChapitres()),
                          );
                        },
                        child: Text(
                          "Chapitres ",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 25.0),
                        ),
                      ),
                    ),
                  ],
                ))));
  }
}

class CustomShapeBorder extends ContinuousRectangleBorder {
  @override
  Path getOuterPath(Rect rect, {TextDirection ?textDirection}) {
    final double innerCircleRadius = 80.0;
    Path path = Path();
    path.lineTo(0, rect.height);
    path.quadraticBezierTo(rect.width / 2 - (innerCircleRadius / 2) - 20,
        rect.height + 10, rect.width / 2 - 50, rect.height + 30);
    path.cubicTo(
        rect.width / 2 - 30,
        rect.height + innerCircleRadius - 20,
        rect.width / 2 + 30,
        rect.height + innerCircleRadius - 20,
        rect.width / 2 + 50,
        rect.height + 20);
    path.quadraticBezierTo(rect.width / 2 + (innerCircleRadius / 2) + 20,
        rect.height, rect.width, rect.height);
    path.lineTo(rect.width, 0.0);
    path.close();

    return path;
  }
}
