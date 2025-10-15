class Api {
  static const _host = 'https://tabungan.boash.sch.id/flutter_api';
  // static String _setoran = '$_host/setoran';
  // static String _penarikan = '$_host/penarikan';
  // static String _tabungan = '$_host/tabungan';

  static String login = '$_host/login.php';

  //user
  static String getUsers = '$_host/get_users.php';
  static String updateUser = '$_host/update_user.php';
  static String updateBiodata = '$_host/update_biodata.php';
  static String addUser = '$_host/add.php';

  //setoran
  static String getsMasuk = '$_host/get_setoran.php';

  //penarikan
  static String getsPenarikan = '$_host/get_penarikan.php';

  //tabungan
  static String getsTabungan = '$_host/get_tabungan.php';
  static String getsTabungan2 = '$_host/get_tabungan2.php';
  static String getsTabungan5 = '$_host/get_tabungan5.php';
  static String getsTabungantoday = '$_host/get_tabungantoday.php';

  //transfer
  static String getsTransfer = '$_host/get_transfer.php';
  static String addsTransfer = '$_host/add_transfer.php';
  static String searchTransfer = '$_host/search_tabungan.php';

  //tampilan dashboard
  static String getsJumlahtabungantoday = '$_host/get_jumlahtabungantoday.php';
  static String getsJumlahtabunganminggu =
      '$_host/get_jumlahtabunganminggu.php';
  static String getsJumlahtabunganbulan = '$_host/get_jumlahtabunganbulan.php';
  static String getsJumlahtabunganall = '$_host/get_jumlahtabunganall.php';
}
