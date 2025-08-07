class ClientEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String clientNo;
  final bool isActive;
  final ClientDetailsEntity? clientDetails;
  // final int walletAmount;

  const ClientEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.clientNo,
    required this.isActive,
     this.clientDetails,
    // required this.walletAmount,

  });
}

class ClientDetailsEntity {
  final String gender;
  // final int age;
  final String age;
  final String address;
  final String city;
  final String state;
  final String bloodGroup;
  final String pinCode;


  const ClientDetailsEntity( {
    required this.gender,
    required this.age,
    required this.address,
    required this.city,
    required this.state,
    required this.bloodGroup,
    required this.pinCode,
  });
}



