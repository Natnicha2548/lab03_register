// Lab L3 · registration form.
//
// Event flow you will build (Steps 3–5):
//   onPressed → _register() → validate() → every validator
//     invalid: red messages under the fields
//     valid:   setState(_count++), SnackBar 'Registered: <name> (<id>)', clear
import 'package:flutter/material.dart';

// TODO(Step 4): import 'validators.dart';
// [แก้ใน Step 4] import ไฟล์ validators.dart เพื่อนำฟังก์ชัน validator มาใช้กับ TextFormField
import 'validators.dart';

void main() => runApp(const RegisterApp());

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Lab L3', home: RegisterPage());
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // TODO(Step 3): add the fields
  //   final _formKey = GlobalKey<FormState>();
  //   four TextEditingControllers: _name, _id, _email, _year
  //   int _count = 0;
  // and a dispose() that disposes the four controllers, then super.dispose().
  // [แก้ใน Step 3] เก็บ state ของฟอร์มไว้ใน State เพื่อไม่ให้สร้างใหม่ทุกครั้งที่ build()
  // กุญแจสำหรับอ้างอิง FormState เพื่อเรียก validate() ตรวจทุกช่องพร้อมกัน
  final _formKey = GlobalKey<FormState>();

  // สร้าง TextEditingController แยก 1 ตัวต่อ 1 ช่องกรอก
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();

  // ตัวนับจำนวนการลงทะเบียนที่สำเร็จ เริ่มต้นที่ 0
  int _count = 0;

  // [แก้ใน Step 3] คืนทรัพยากรของ controller ทั้ง 4 ตัวเมื่อหน้านี้ถูกทำลาย แล้วเรียก super.dispose()
  @override
  void dispose() {
    for (final c in [_name, _id, _email, _year]) {
      c.dispose();
    }
    super.dispose();
  }

  // TODO(Step 5): write _register():
  //   1. if (!_formKey.currentState!.validate()) return;
  //   2. read name and id with .text.trim()
  //   3. setState(() => _count++);
  //   4. show SnackBar(content: Text('Registered: $name ($id)'))
  //   5. clear the four controllers
  // Then delete the `skip:` in test/register_page_test.dart.
  // [แก้ใน Step 5] จัดการ event ตอนกด Register ตามลำดับ validate → setState → SnackBar → ล้างช่อง
  void _register() {
    // 1. ตรวจทุกช่องใน Form ถ้าไม่ผ่านให้หยุดทันที (ไม่เพิ่มตัวนับ ไม่แสดง SnackBar ไม่ล้างช่อง)
    if (!_formKey.currentState!.validate()) return;

    // 2. อ่านค่า name และ id โดยตัดช่องว่างหัว-ท้ายด้วย .trim() (ตรงกับ AC2)
    final name = _name.text.trim();
    final id = _id.text.trim();

    // 3. เพิ่มตัวนับภายใน setState เพื่อให้หน้าจอ rebuild แล้วแสดงเลขที่อัปเดต
    setState(() => _count++);

    // 4. แสดง SnackBar แจ้งผลด้วยชื่อและรหัสที่ trim แล้ว
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Registered: $name ($id)')),
    );

    // 5. ล้างข้อมูลในช่องกรอกทั้ง 4 ช่องให้ว่างหลังลงทะเบียนสำเร็จ (ตรงกับ AC6)
    for (final c in [_name, _id, _email, _year]) {
      c.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO(Step 3): Change the title to 'Lab L3 · ' + your student ID.
    // TODO(Step 4): body: Form(key: _formKey) > ListView(padding 16):
    //   four TextFormField (controller, InputDecoration(labelText: …),
    //   validator: validate…) with the labels Name, Student ID, Email, Year,
    //   SizedBox(16), FilledButton 'Register' (onPressed: () {} for now),
    //   SizedBox(16), Text('Registered: $_count')
    // (add the import of validators.dart at the top first.)
    return Scaffold(
      // [แก้ใน Step 3] เปลี่ยน [ID] เป็นรหัสนักศึกษาของคุณจริง (เช่น 'Lab L3 · 67103556')
      appBar: AppBar(title: const Text('Lab L3 · 67103556')),
      // [แก้ใน Step 4] สร้าง Form ผูกกับ _formKey และใช้ ListView เพื่อให้เลื่อนได้ตอนคีย์บอร์ดเปิด
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ช่อง Name เชื่อมกับ _name และส่งชื่อฟังก์ชัน validateName แบบไม่มี ()
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: validateName,
            ),
            const SizedBox(height: 12),

            // ช่อง Student ID เชื่อมกับ _id และส่งชื่อฟังก์ชัน validateStudentId
            TextFormField(
              controller: _id,
              decoration: const InputDecoration(labelText: 'Student ID'),
              keyboardType: TextInputType.number,
              validator: validateStudentId,
            ),
            const SizedBox(height: 12),

            // ช่อง Email เชื่อมกับ _email และส่งชื่อฟังก์ชัน validateEmail
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
              validator: validateEmail,
            ),
            const SizedBox(height: 12),

            // ช่อง Year เชื่อมกับ _year และส่งชื่อฟังก์ชัน validateYear
            TextFormField(
              controller: _year,
              decoration: const InputDecoration(labelText: 'Year'),
              keyboardType: TextInputType.number,
              validator: validateYear,
            ),
            const SizedBox(height: 16),

            // [แก้ใน Step 5] เปลี่ยนจาก validate ตรงๆ มาเรียก _register แทน
            FilledButton(
              onPressed: _register,
              child: const Text('Register'),
            ),
            const SizedBox(height: 16),

            // แสดงจำนวนการลงทะเบียนที่สำเร็จ
            Text('Registered: $_count'),
          ],
        ),
      ),  
    );
  }
}
