import 'dart:developer' as developer;

class Student {
  String? admissionNo;
  String? rollNo;
  String? fullName;
  String? studentClass;
  String? section;
  String? vehicleTransport;
  String? address1;
  String? address2;
  String? city;
  String? contactNo;
  String? gender;
  DateTime? dateOfBirth;
  String? religion;
  String? category;
  DateTime? admissionDate;
  String? registrationNo;
  String? photo;
  List<String>? receivedDocs;
  String? session;
  String? lastSchoolName;
  String? lastExamName;
  String? examResult;
  String? result;
  String? boardName;
  String? studentAadharNo;
  String? fatherName;
  String? fatherMobile;
  String? fatherQualification;
  String? email;
  String? oldBalance;
  String? fatherOccupation;
  DateTime? fatherDob;
  String? fatherAadhaar;
  String? motherName;
  String? motherMobile;
  String? motherQualification;
  String? motherOccupation;
  DateTime? motherDob;
  String? motherAadhaar;
  String? samagraId;
  String? bankAccountNo;
  String? ifscCode;
  String? rteStudent;
  String? rteAdmissionBase;
  String? certificateNo;
  String? udiseCode;
  String? rationCard;
  String? boardRegNo;
  String? house;
  String? discountCategory;
  String? penNumber;
  String? bloodGroup;
  bool? sendSms;
  bool? sendWhatsApp;

  Student({
    this.admissionNo,
    this.rollNo,
    this.fullName,
    this.studentClass,
    this.section,
    this.vehicleTransport,
    this.address1,
    this.address2,
    this.city,
    this.contactNo,
    this.gender,
    this.dateOfBirth,
    this.religion,
    this.category,
    this.admissionDate,
    this.registrationNo,
    this.photo,
    this.receivedDocs,
    this.session,
    this.lastSchoolName,
    this.lastExamName,
    this.examResult,
    this.result,
    this.boardName,
    this.studentAadharNo,
    this.fatherName,
    this.fatherMobile,
    this.fatherQualification,
    this.email,
    this.oldBalance,
    this.fatherOccupation,
    this.fatherDob,
    this.fatherAadhaar,
    this.motherName,
    this.motherMobile,
    this.motherQualification,
    this.motherOccupation,
    this.motherDob,
    this.motherAadhaar,
    this.samagraId,
    this.bankAccountNo,
    this.ifscCode,
    this.rteStudent,
    this.rteAdmissionBase,
    this.certificateNo,
    this.udiseCode,
    this.rationCard,
    this.boardRegNo,
    this.house,
    this.discountCategory,
    this.penNumber,
    this.bloodGroup,
    this.sendSms,
    this.sendWhatsApp,
  });

  Map<String, dynamic> toMap() {
    return {
      'admissionNo': admissionNo,
      'rollNo': rollNo,
      'fullName': fullName,
      'studentClass': studentClass,
      'section': section,
      'vehicleTransport': vehicleTransport,
      'address1': address1,
      'address2': address2,
      'city': city,
      'contactNo': contactNo,
      'gender': gender,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'religion': religion,
      'category': category,
      'admissionDate': admissionDate?.toIso8601String(),
      'registrationNo': registrationNo,
      'photo': photo,
      'receivedDocs': receivedDocs,
      'session': session,
      'lastSchoolName': lastSchoolName,
      'lastExamName': lastExamName,
      'examResult': examResult,
      'result': result,
      'boardName': boardName,
      'studentAadharNo': studentAadharNo,
      'fatherName': fatherName,
      'fatherMobile': fatherMobile,
      'fatherQualification': fatherQualification,
      'email': email,
      'oldBalance': oldBalance,
      'fatherOccupation': fatherOccupation,
      'fatherDob': fatherDob?.toIso8601String(),
      'fatherAadhaar': fatherAadhaar,
      'motherName': motherName,
      'motherMobile': motherMobile,
      'motherQualification': motherQualification,
      'motherOccupation': motherOccupation,
      'motherDob': motherDob?.toIso8601String(),
      'motherAadhaar': motherAadhaar,
      'samagraId': samagraId,
      'bankAccountNo': bankAccountNo,
      'ifscCode': ifscCode,
      'rteStudent': rteStudent,
      'rteAdmissionBase': rteAdmissionBase,
      'certificateNo': certificateNo,
      'udiseCode': udiseCode,
      'rationCard': rationCard,
      'boardRegNo': boardRegNo,
      'house': house,
      'discountCategory': discountCategory,
      'penNumber': penNumber,
      'bloodGroup': bloodGroup,
      'sendSms': sendSms,
      'sendWhatsApp': sendWhatsApp,
    };
  }

  static DateTime? _parseDate(dynamic date) {
    if (date == null) return null;
    if (date is DateTime) return date;
    if (date is String) {
      try {
        return DateTime.parse(date);
      } catch (e) {
        developer.log('Error parsing date string: $date', name: 'Student.fromMap');
        return null;
      }
    }
    return null;
  }

  static Student fromMap(Map<String, dynamic> map) {
    return Student(
      admissionNo: map['admissionNo'],
      rollNo: map['rollNo'],
      fullName: map['fullName'],
      studentClass: map['studentClass'],
      section: map['section'],
      vehicleTransport: map['vehicleTransport'],
      address1: map['address1'],
      address2: map['address2'],
      city: map['city'],
      contactNo: map['contactNo'],
      gender: map['gender'],
      dateOfBirth: _parseDate(map['dateOfBirth']),
      religion: map['religion'],
      category: map['category'],
      admissionDate: _parseDate(map['admissionDate']),
      registrationNo: map['registrationNo'],
      photo: map['photo'],
      receivedDocs: map['receivedDocs'] != null ? List<String>.from(map['receivedDocs']) : null,
      session: map['session'],
      lastSchoolName: map['lastSchoolName'],
      lastExamName: map['lastExamName'],
      examResult: map['examResult'],
      result: map['result'],
      boardName: map['boardName'],
      studentAadharNo: map['studentAadharNo'],
      fatherName: map['fatherName'],
      fatherMobile: map['fatherMobile'],
      fatherQualification: map['fatherQualification'],
      email: map['email'],
      oldBalance: map['oldBalance'],
      fatherOccupation: map['fatherOccupation'],
      fatherDob: _parseDate(map['fatherDob']),
      fatherAadhaar: map['fatherAadhaar'],
      motherName: map['motherName'],
      motherMobile: map['motherMobile'],
      motherQualification: map['motherQualification'],
      motherOccupation: map['motherOccupation'],
      motherDob: _parseDate(map['motherDob']),
      motherAadhaar: map['motherAadhaar'],
      samagraId: map['samagraId'],
      bankAccountNo: map['bankAccountNo'],
      ifscCode: map['ifscCode'],
      rteStudent: map['rteStudent'],
      rteAdmissionBase: map['rteAdmissionBase'],
      certificateNo: map['certificateNo'],
      udiseCode: map['udiseCode'],
      rationCard: map['rationCard'],
      boardRegNo: map['boardRegNo'],
      house: map['house'],
      discountCategory: map['discountCategory'],
      penNumber: map['penNumber'],
      bloodGroup: map['bloodGroup'],
      sendSms: map['sendSms'],
      sendWhatsApp: map['sendWhatsApp'],
    );
  }
}

List<Student> studentList = [
  Student(
    fullName: 'Gaurav',
    fatherName: 'Rajesh Kumar',
    admissionNo: '1222',
    admissionDate: DateTime(2023, 5, 1),
    studentClass: 'LKG',
    section: 'A',
    gender: 'Boy',
    contactNo: '8904811788',
  ),
  Student(
    fullName: 'Jane Doe',
    fatherName: 'John Doe',
    admissionNo: '1223',
    admissionDate: DateTime(2023, 6, 15),
    studentClass: 'UKG',
    section: 'B',
    gender: 'Girl',
    contactNo: '9876543210',
  ),
];
