import 'package:constructora_tfg/services/obra_service.dart';
import 'package:flutter/material.dart';

//Clase dedicada qa la creción de un formulario
//para crear nuevas obras
class FormularioCrearObra extends StatefulWidget {
  final int usuarioId;
  const FormularioCrearObra({super.key, required this.usuarioId});

  @override
  State<StatefulWidget> createState() => _FormularioCrearObraState();
}

class _FormularioCrearObraState extends State<FormularioCrearObra> {
  final _formKey = GlobalKey<FormState>();
  //Creamos los controladores para guardar los datos
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _direccionController = TextEditingController();
  final TextEditingController _localidadController = TextEditingController();
  final TextEditingController _latitudController = TextEditingController();
  final TextEditingController _longitudController = TextEditingController();
  final TextEditingController _presupuestoController = TextEditingController();
  DateTime? _fechaInicio;
  DateTime? _fechaFin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nueva Obra"),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildInput(
                //Creamos el formulario con todos los datos de una obra
                //para guardar todos sus nuevos datos
                _nombreController,
                "Nombre de la obra",
                Icons.business,
              ),
              _buildInput(_direccionController, "Dirección", Icons.location_on),
              _buildInput(_localidadController, "Localidad", Icons.map),
              _buildInput(
                _presupuestoController,
                "Presupuesto (€)",
                Icons.euro,
                keyboard: TextInputType.number,
              ),

              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _buildInput(
                      _latitudController,
                      "Latitud",
                      Icons.explore,
                      keyboard: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildInput(
                      _longitudController,
                      "Longitud",
                      Icons.explore,
                      keyboard: TextInputType.number,
                    ),
                  ),
                ],
              ),

              //Selectores de fecha para fecha_inicio
              ListTile(
                title: Text(
                  _fechaInicio == null
                      ? "Seleccionar Fecha Inicio"
                      : "Inicio: ${_fechaInicio!.toLocal()}".split(' ')[0],
                ),
                leading: const Icon(Icons.calendar_today),
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) setState(() => _fechaInicio = picked);
                },
              ),

              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _guardar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  "CREAR OBRA",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //Método para crear los campos de texto
  Widget _buildInput(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        //Validación obligatoria
        validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
      ),
    );
  }

  //Método para guardar los datos en una obra
  void _guardar() async {
    if (_formKey.currentState!.validate()) {
      final nuevaObra = {
        "nombre": _nombreController.text,
        "direccion": _direccionController.text,
        "localidad": _localidadController.text,
        "latitud": double.tryParse(_latitudController.text),
        "longitud": double.tryParse(_longitudController.text),
        "presupuesto": double.tryParse(_presupuestoController.text),
        "fechaInicio": _fechaInicio?.toIso8601String(),
        "fechaFin": _fechaFin?.toIso8601String(),
        "cliente":{"id": widget.usuarioId},
      };

      //Comprobamos que se haya creado la obra correctamente
      bool exito = await ObraService().crearObra(nuevaObra);
      if (exito && mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Obra guardada")));
      }
    }
  }
}
