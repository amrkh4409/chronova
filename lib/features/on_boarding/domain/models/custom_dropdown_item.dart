class CustomDropdownItem {
  final String label;
  dynamic value;

  CustomDropdownItem({
    required this.label,
    required this.value,
  });


  // convert form json to object
  factory CustomDropdownItem.fromJson(Map<String, dynamic> json) {
    return CustomDropdownItem(label: json['label'], value: json['value']);
  }

  // convert object to json
  Map<String, dynamic> toJson() => {'label': label, 'value': value};
}
