// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DataMahasiswa {
    // Definisi struct Mahasiswa
    struct Mahasiswa {
        string nama;
        uint umur;
        string nim;
        string jurusan;
    }

    // Array untuk menyimpan data mahasiswa
    Mahasiswa[] public daftarMahasiswa;

    // Mapping untuk mencari data mahasiswa berdasarkan NIM
    mapping(string => Mahasiswa) public dataByNIM;

    // Fungsi untuk menambahkan mahasiswa
    function tambahMahasiswa(
        string memory _nama,
        uint _umur,
        string memory _nim,
        string memory _jurusan
    ) public {
        Mahasiswa memory mahasiswaBaru = Mahasiswa(_nama, _umur, _nim, _jurusan);
        daftarMahasiswa.push(mahasiswaBaru);
        dataByNIM[_nim] = mahasiswaBaru;
    }

    // Fungsi untuk mengambil data mahasiswa berdasarkan index
    function getMahasiswa(uint index) public view returns (
        string memory nama,
        uint umur,
        string memory nim,
        string memory jurusan
    ) {
        Mahasiswa memory m = daftarMahasiswa[index];
        return (m.nama, m.umur, m.nim, m.jurusan);
    }

    // Fungsi untuk mengambil data mahasiswa berdasarkan NIM
    function getMahasiswaByNIM(string memory _nim) public view returns (
        string memory nama,
        uint umur,
        string memory jurusan
    ) {
        Mahasiswa memory m = dataByNIM[_nim];
        return (m.nama, m.umur, m.jurusan);
    }

    // Fungsi untuk mengambil seluruh data mahasiswa
    function getAllMahasiswa() public view returns (Mahasiswa[] memory) {
        return daftarMahasiswa;
    }
    // Jumlah total mahasiswa
    function jumlahMahasiswa() public view returns (uint) {
        return daftarMahasiswa.length;
    }
}
