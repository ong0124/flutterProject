class AppValidator {
  static String? requiredField(String val) {
    if (val.isEmpty) {
      return '不能为空';
    } else {
      return null;
    }
  }

  static String? passFieldValidator(String val) {
    if (val.isEmpty) {
      return '不能为空';
    }
    if (val.length < 8) {
      return '必须大于8位数字';
    }
    if (!val.contains(RegExp(r'[A-Z]'))) {
      return '至少输入 1 个大写字符';
    }
    if (!val.contains(RegExp(r'[a-z]'))) {
      return '至少输入 1 个小写字符';
    }
    if (!val.contains(RegExp(r'[0-9]'))) {
      return '至少输入1个数字';
    } else {
      return null;
    }
  }
}
