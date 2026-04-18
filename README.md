# animated_stepper

A stepper widget with simple animation.

## Widget Properties
Berikut adalah daftar properties dari animated stepper dan kegunaan dari properties yang dimiliki:

#### totalStep
<b>totalStep</b> digunakan untuk menentukan jumlah step dari animated stepper widget yang akan dibuat, properti ini wajib dikirim saat membuat widget, bertipe data [int], dan nilai yang diberikan tidak boleh kurang dari sama dengan 0.

#### currentStep
<b>currentStep</b> digunakan untuk menentukan step nomor berapa yang sedang aktif dari animated stepper widget yang akan dibuat, properti ini wajib dikirim saat membuat widget, bertipe data [int], dan nilai yang diberikan tidak boleh kurang dari sama dengan 0 atau melebihi nilai totalStep.

#### animationDuration
<b>animationDuration</b> digunakan untuk menentukan seberapa lama animasi yang akan dijalankan pada widget, properti ini memiliki default value Duration(milliseconds: 1000)/1000ms sehingga tidak wajib dikirim ketika membuat widget, bertipe data [Duration], dan nilai tidak boleh bernilai Duration.zero / 0.

#### curveAnimation
<b>curveAnimation</b> digunakan untuk menentukan jenis animasi yang akan digunakan oleh animated stepper widget yang akan dibuat, properti ini memiliki default value  Curves.linear yang menjalankan animasi secara linear sehingga tidak wajib dikirim ketika membuat widget dan bertipe data [Curve].

#### barColor
<b>barColor</b> digunakan untuk menentukan warna garis penyambung antar step yang belum selesai/terlewati dari animated stepper widget yang akan dibuat, properti ini telah memiliki default value Colors.black/hitam sehingga tidak wajib dikirim ketika membuat widget dan bertipe data [Color].

#### backgroundColor
<b>backgroundColor</b> digunakan untuk menentukan warna lingkaran tiap step yang belum selesai/terlewati dari animated stepper widget yang akan dibuat, properti ini telah memiliki default value Colors.black/hitam sehingga tidak wajib dikirim ketika membuat widget dan bertipe data [Color].

#### finishedColor
<b>finishedColor</b> digunakan untuk menentukan warna lingkaran dan garis penyambung tiap step yang telah selesai/terlewati dari animated stepper widget yang akan dibuat, properti ini telah memiliki default value Colors.green/hijau sehingga tidak wajib dikirim ketika membuat widget dan bertipe data [Color].

#### activeColor
<b>activeColor</b> digunakan untuk menentukan warna lingkaran untuk step yang saat ini sedang aktif dari animated stepper widget yang akan dibuat, properti ini memiliki default value Colors.blue/biru sehingga tidak wajib dikirim ketika membuat widget dan bertipe data [Color].

#### textColor
<b>textColor</b> digunakan untuk menentukan warna teks pada tiap lingkaran step dari animated stepper widget yang akan dibuat, properti ini telah memiliki default value Colors.white/putih dan tidak wajib dikirim ketika membuat widget dan bertipe data [Color].

#### currentStepState
<b>currentStepState</b> digunakan untuk menentukan teks yang ditampilkan adalah nomor step atau icon ceklis pada lingkaran step jika step yang aktif saat ini sedang aktif adalah step terakhir dari animated stepper widget yang akan dibuat, properti ini telah memiliki default value StepperState.indexed dan tidak wajib dikirim ketika membuat widget dan bertipe data [StepperState].


## Menjalankan Widget Test
pada animated stepper widget untuk menjalankan widget test cukup mengetikkan baris berikut pada terminal:
```yaml
flutter test
```

## Demo Screen
![Demo Screen](https://drive.google.com/file/d/1aKhSjzd5SCeHRS99esRWKbfrwqFZxUfu/view?usp=sharing)
Pada demo screen seperti gambar diatas terdapat beberapa field dan tombol yang bisa digunakan untuk mengatur parameter dari animated stepper widget yang telah dibuat, dengan rincian sebagai berikut:

#### Tombol Previous
Tombol previous bisa digunakan untuk mengakses step sebelumnya dari current/active step dengan mengubah nilai pada properti <b>currentStep</b> animated stepper widget yang telah dibuat, tombol akan terdisable jika current/active step adalah step pertama.

#### Tombol Next / Tombol Submit
Tombol next bisa digunakan untuk mengakses step selanjutnya dari current/active step dengan mengubah nilai pada properti <b>currentStep</b>, pada step terakhir teks akan berubah menjadi tombol submit untuk menyelesaikan rangkaian step yang ada dan kemudian akan terdisable jika sudah disubmit.

#### Kolom Total Step
Kolom Total Step bisa digunakan untuk mengubah total step yang dimiliki oleh animated stepper widget yang akan dibuat untuk diberikan pada properti <b>totalStep</b>, nilai yang diberikan tidak boleh kurang dari 0.

#### Kolom Current Step
Kolom Current Step bisa digunakan untuk mengubah current/active step yang dimiliki oleh animated stepper widget yang telah dibuat untuk diberikan pada properti <b>currentStep</b>, nilai yang diberikan tidak boleh kurang dari 0 dan melebihi nilai dari total step.

#### Kolom Duration
Kolom Duration bisa digunakan untuk mengubah seberapa lama durasi dari animasi yang dimiliki oleh animated stepper widget yang telah dibuat untuk diberikan pada properti <b>animationDuration</b>, nilai yang diberikan dalam miliseconds dan tidak boleh kurang dari 0.

#### Tombol Bar Color
Tombol Bar Color bisa digunakan untuk membuka dialog color picker untuk memilih warna yang akan diberikan pada properti <b>barColor</b> yang dimiliki oleh animated stepper widget yang telah dibuat untuk mengubah warna garis penghubung step yang belum selesai, nilai terpilih akan ditampilkan sebagai warna background tombol.

#### Tombol Background Color
Tombol Background Color bisa digunakan untuk membuka dialog color picker untuk memilih warna yang akan diberikan pada properti <b>backgroundColor</b> yang dimiliki oleh animated stepper widget yang telah dibuat untuk mengubah warna lingkaran step yang belum selesai atau bukan current/active step, nilai terpilih akan ditampilkan sebagai warna background tombol.

#### Tombol Active Color
Tombol Active Color bisa digunakan untuk membuka dialog color picker untuk memilih warna yang akan diberikan pada properti <b>activeColor</b> yang dimiliki oleh animated stepper widget yang telah dibuat untuk mengubah warna lingkaran current/active step, nilai terpilih akan ditampilkan sebagai warna background tombol.

#### Tombol Finished Color
Tombol Finished Color bisa digunakan untuk membuka dialog color picker untuk memilih warna yang akan diberikan pada properti <b>finishedColor</b> yang dimiliki oleh animated stepper widget yang telah dibuat untuk mengubah warna lingkaran dan garis penghubung pada step yang sudah selesai/terlewati, nilai terpilih akan ditampilkan sebagai warna background tombol.

#### Tombol Text Color
Tombol Text Color bisa digunakan untuk membuka dialog color picker untuk memilih warna yang akan diberikan pada properti <b>textColor</b> yang dimiliki oleh animated stepper widget yang telah dibuat untuk mengubah warna teks pada lingkaran step, nilai terpilih akan ditampilkan sebagai warna background tombol.


## Contoh penggunaan

<b>Contoh penggunaan</b>
```dart
    int totalStep = 10;
    int currentStep = 3;
    Duration duration = const Duration(milliseconds: 1000);
    Color barColor = Colors.black;
    Color backgroundColor = Colors.black;
    Curve curveAnimation = Curves.linear;
    
    Color activeColor = Colors.blue;
    Color finishedColor = Colors.green;
    Color textColor = Colors.white;
    
    StepperState currentStepState = StepperState.indexed;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      AnimatedStepperWidget(
        totalStep: totalStep,
        currentStep: currentStep,
        animationDuration: duration,
        barColor: barColor, 
        curveAnimation: curveAnimation,
        backgroundColor: backgroundColor,
        activeColor: activeColor,
        finishedColor: finishedColor,
        textColor: textColor,
        currentStepState: currentStepState,
      ),
      Container(
        margin: const EdgeInsets.symmetric(vertical: 16),
        child: Row(children: [
          Expanded(
            child: ElevatedButton(
              onPressed: currentStep > 1 ? () {
                currentStep--;
                currentStepState = StepperState.indexed;
                setState(() {});
              } : null,
              child: const Text("Previous"),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: currentStepState != StepperState.complete? () {
                if (currentStep < totalStep) {
                  currentStep++;
                  currentStepState = StepperState.indexed;
                } else {
                  currentStepState = StepperState.complete;
                }
                setState(() {});
              } : null,
              child: Text(currentStep < totalStep ? "Next" : "Submit"),
            ),
          )
        ]),
      ),
    ]);
  }
```


