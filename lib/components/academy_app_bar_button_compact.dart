import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/whiskaner_academy/whiskaner_academy_page.dart';

class AcademyAppBarButtonCompact extends StatelessWidget {
  const AcademyAppBarButtonCompact({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
      child: InkWell(
        onTap: () {
          logFirebaseEvent('ACADEMY_APPBAR_BUTTON_PRESSED');
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WhiskanerAcademyPage(),
            ),
          );
        },
        child: Container(
          padding: EdgeInsetsDirectional.fromSTEB(10.0, 6.0, 10.0, 6.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFFA9038), // Naranja
                Color(0xFFE8822A), // Naranja más oscuro
                Color(0xFFB8860B), // Dorado
                Color(0xFF8A2BE2), // Violeta
              ],
              stops: [0.0, 0.3, 0.7, 1.0],
              begin: AlignmentDirectional(-1.0, -1.0),
              end: AlignmentDirectional(1.0, 1.0),
            ),
            borderRadius: BorderRadius.circular(25.0),
            border: Border.all(
              color: Color(0xFFFFD700), // Dorado
              width: 1.5,
            ),
            boxShadow: [
              // Sombra Principal (Profundidad)
              BoxShadow(
                blurRadius: 8.0,
                color: Color(0x60000000), // Negro 60% opacidad
                offset: Offset(0.0, 4.0),
                spreadRadius: 0.0,
              ),
              // Sombra Interna (Efecto 3D)
              BoxShadow(
                blurRadius: 4.0,
                color: Color(0x80FA9038), // Naranja 80% opacidad
                offset: Offset(0.0, -2.0),
                spreadRadius: -2.0,
              ),
              // Brillo Superior
              BoxShadow(
                blurRadius: 6.0,
                color: Color(0x40FFFFFF), // Blanco 40% opacidad
                offset: Offset(0.0, -1.0),
                spreadRadius: -1.0,
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              // Overlay de Profundidad
              gradient: LinearGradient(
                colors: [
                  Color(0x20FFFFFF), // Brillo superior
                  Color(0x00FFFFFF), // Transparente en el medio
                  Color(0x30000000), // Sombra inferior
                ],
                stops: [0.0, 0.5, 1.0],
                begin: AlignmentDirectional(0.0, -1.0),
                end: AlignmentDirectional(0.0, 1.0),
              ),
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Ícono con fondo semi-transparente
                Container(
                  padding: EdgeInsets.all(4.0),
                  decoration: BoxDecoration(
                    color: Color(0x30FFFFFF), // Blanco semi-transparente
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 12.0,
                  ),
                ),
                SizedBox(width: 8.0),
                // Texto "ACADEMY"
                Text(
                  'ACADEMY',
                  style: GoogleFonts.poppins(
                    fontSize: 9.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.8,
                    shadows: [
                      Shadow(
                        color: Color(0x80000000),
                        offset: Offset(1.0, 1.0),
                        blurRadius: 2.0,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
