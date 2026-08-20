import 'package:flutter/material.dart';

class ContadorPantalla extends StatefulWidget {
  const ContadorPantalla({super.key});

  @override
  State<ContadorPantalla> createState() => _ContadorPantallaState();
}

class _ContadorPantallaState extends State<ContadorPantalla> {
int contador= 0;
Color inicial = Colors.black;


void aumentar (){
  setState(() {
  contador=contador+1;   
  });
 
}

void disminuir (){
  setState(() {
  contador=contador-1;  
  });
  
}
void reiniciar (){
  setState(() {
  contador=0;   
  });
 
}

void mulx2 (){
  setState(() {
    
   contador=contador*2; 
  });
   
 
}

void colorojo (){
  setState(() {
    inicial= Colors.red;
  });
}
void coloramarillo (){
  setState(() {
    inicial= Colors.yellow;
  });
}
void colorverde (){
  setState(() {
    inicial= Colors.green;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text('Aprende StatefulWidget'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
        Text('Número actual',
        style: TextStyle(
          color: Colors.black87,
          fontSize: 30,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold
        ),),

        Text(

          contador.toString(),
          style: TextStyle(
            fontSize: 40, fontWeight: FontWeight.bold, color: inicial
            ),
        ),

        SizedBox(height: 20,),

        Row(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
              onPressed: (){
                disminuir();

              }, child: const Text('Restar')),

              SizedBox(width: 20,),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
              onPressed: (){
                 aumentar();

              }, child: const Text('Sumar')),

              SizedBox(width: 20,),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
                onPressed: (){
                  reiniciar();
                }, 
                child: const Text('Reiniciar')),

                SizedBox(width: 20,),

                ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
                onPressed: (){
                  mulx2();
                }, 
                child: const Text('x2')),

                SizedBox(width: 20,),

                ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
                onPressed: (){
                  colorojo();
                }, 
                child: const Text('Color Rojo')),

                SizedBox(width: 20,),

                ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
                onPressed: (){
                  coloramarillo();
                }, 
                child: const Text('Color Amarillo')),


                SizedBox(width: 20,),

                ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white
              ),
                onPressed: (){
                  colorverde();
                }, 
                child: const Text('Color Verde')),

          ],
        )

          ]
      ),
      )
    );
  }
}