// Lab L3 · validators. Pure Dart: each function returns an error message,
// or null when the value is valid (null is the Form's signal for "OK").
// Check in order: empty → type → range. Start every function with
//   final text = value?.trim() ?? '';
//
// The bodies below are placeholders (they accept everything) so that the
// project and the tests compile. Replace them as the lab slides say.

// Regex สำหรับตรวจว่ามีเฉพาะตัวเลข 0-9 อย่างน้อย 1 ตัวขึ้นไป
final RegExp _digits = RegExp(r'^\d+$');

// Regex สำหรับตรวจรูปแบบอีเมลเบื้องต้น: มีข้อความ@ข้อความ.ข้อความ และไม่มีช่องว่าง
final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

// TODO(Step 1) · AC1: empty → 'Required' · longer than 50 → 'Max 50 characters'
// [แก้ใน Step 1] · AC1: ว่าง → 'Required' · ยาวเกิน 50 → 'Max 50 characters'
String? validateName(String? value) {
  // ตัดช่องว่างหัว-ท้ายก่อนเสมอ หากเป็น null ให้เป็นสตริงว่าง ''
  final text = value?.trim() ?? '';

  // 1. ตรวจว่าว่างไหม
  if (text.isEmpty) return 'Required';

  // 2. ตรวจความยาวสูงสุดไม่เกิน 50 ตัวอักษร
  if (text.length > 50) return 'Max 50 characters';

  // ผ่านทุกเงื่อนไข คืน null
  return null; // placeholder
}

// TODO(Step 1) · AC3: empty → 'Required' · not only digits → 'Digits only'
// (use RegExp(r'^\d+$').hasMatch(text)) · length not 7–10 → 'Must be 7–10 digits'
// [แก้ใน Step 1] · AC3: ว่าง → 'Required' · ไม่ใช่ตัวเลขล้วน → 'Digits only'
// · ความยาวไม่อยู่ในช่วง 7–10 → 'Must be 7-10 digits'
String? validateStudentId(String? value) {
  // ตัดช่องว่างหัว-ท้ายก่อนเสมอ หากเป็น null ให้เป็นสตริงว่าง ''
  final text = value?.trim() ?? '';

  // ลำดับที่ 1 (ว่าง): ถ้าว่างคืน 'Required'
  if (text.isEmpty) return 'Required';

  // ลำดับที่ 2 (รูปแบบ): ถ้ามีตัวอักษรที่ไม่ใช่ตัวเลข คืน 'Digits only'
  if (!_digits.hasMatch(text)) return 'Digits only';

  // ลำดับที่ 3 (ความยาว): ถ้าน้อยกว่า 7 หรือมากกว่า 10 คืน 'Must be 7-10 digits'
  if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';

  // ผ่านทุกเงื่อนไข คืน null
  return null; // placeholder
}

// TODO(Step 2) · AC4: empty → 'Required' · does not match
// RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$') → 'Invalid email'
// [แก้ใน Step 2] · AC4: ว่าง → 'Required' · ไม่ตรงรูปแบบอีเมล → 'Invalid email'
String? validateEmail(String? value) {
  // ตัดช่องว่างหัว-ท้ายก่อนเสมอ หากเป็น null ให้เป็นสตริงว่าง ''
  final text = value?.trim() ?? '';

  // 1. ตรวจว่าว่างไหม
  if (text.isEmpty) return 'Required';

  // 2. ตรวจรูปแบบอีเมลว่ามี @ และ . และไม่มีช่องว่างไหม
  if (!_email.hasMatch(text)) return 'Invalid email';

  // ผ่านทุกเงื่อนไข คืน null
  return null; // placeholder
}

// TODO(Step 2) · AC5: empty → 'Required' · int.tryParse(text) is null →
// 'Numbers only' · outside 1–8 → 'Must be 1–8'
// [แก้ใน Step 2] · AC5: ว่าง → 'Required' · แปลงเป็น int ไม่ได้ → 'Numbers only'
// · อยู่นอกช่วง 1–8 → 'Must be 1-8'
String? validateYear(String? value) {
  // ตัดช่องว่างหัว-ท้ายก่อนเสมอ หากเป็น null ให้เป็นสตริงว่าง ''
  final text = value?.trim() ?? '';

  // ลำดับที่ 1 (ว่าง): ถ้าว่างคืน 'Required'
  if (text.isEmpty) return 'Required';

  // ลำดับที่ 2 (รูปแบบตัวเลข): ใช้ int.tryParse เพื่อไม่ให้แอป crash ถ้าไม่ใช่ตัวเลข
  final year = int.tryParse(text);
  if (year == null) return 'Numbers only';

  // ลำดับที่ 3 (ขอบเขต 1–8): ขอบอยู่ที่ 0/1 และ 8/9 หากอยู่นอกช่วง 1..8 คืน 'Must be 1-8'
  if (year < 1 || year > 8) return 'Must be 1–8';

  // ผ่านทุกเงื่อนไข คืน null
  return null; // placeholder
}
