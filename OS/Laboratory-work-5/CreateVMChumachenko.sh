#Додати шлях до executable-файлів до змінної PATH:
export PATH=$PATH:"C:\Program File\Oracle\VirtualBox"

#Дати назву:
VBoxManage createvm --name "Ubuntu for Chumachenko2" --register

#Встановлення параметрів віртальної машини:
#розмір оперативної пам’яті
VBoxManage modifyvm "Ubuntu for Chumachenko2" --memory 2359

#кількість ядер процесору
VBoxManage modifyvm "Ubuntu for Chumachenko2" --cpus 1

#розмір оперативної пам’яті графічної карти
VBoxManage modifyvm "Ubuntu for Chumachenko2" --vram 133

#мережева карта з конфігурацією NAT
VBoxManage modifyvm "Ubuntu for Chumachenko2" --nic1 nat

#правило Port Forwarding на першу мережеву карту
VBoxManage modifyvm "Ubuntu for Chumachenko2" --natpf1 "SSH,tcp,127.0.0.1,1234,10.0.2.15,22"

#контролер IntelAHCI з інтерфейсом sata-типу
VBoxManage storagectl "Ubuntu for Chumachenko2" --name "ChumachenkoSATA" --add sata --controller IntelAHCI

#контролер PIIX4 з інтерфейсом ide-типу
VBoxManage storagectl "Ubuntu for Chumachenko2" --name "ChumachenkoIDE" --add ide --controller PIIX4

#віртуальне сховище даних, розміщене у файлі з назвою DiskSurname.vdi
VBoxManage createmedium --filename DiskChumachenko.vdi --size 9320

#Підключення віртуального сховища до контролеру інтерфейсу(ISO-файл ubuntu-14.04.6-server-amd64.iso з інсталяцією ОС Linux)
VBoxManage storageattach "Ubuntu for Chumachenko2" --storagectl "ChumachenkoIDE" --port 0 --device 0 --type hdd --medium "DiskChumachenko.vdi"
VBoxManage storageattach "Ubuntu for Chumachenko 2" --storagectl "ChumachenkoIDE" --port 1 --device 0 --type dvddrive --medium "C:\Users\ЕпицентртК\Downloads\ubuntu-14.04.6-server-amd64.iso"

#Запуск віртуальної машини
VBoxManage startvm "Ubuntu for Chumachenko2"

#Призупинити роботу віртуальної машини
VBoxManage controlvm "Ubuntu for Chumachenko2" pause

#Повторно запустити призупинену віртуальну машину
VBoxManage controlvm "Ubuntu for Chumachenko2" resume

#Зупинити віртуальну машину
VBoxManage controlvm "Ubuntu for Chumachenko2" poweroff

#Зняти з реєстрації віртуальну машину та видалити всі пов’язані з нею файли
VBoxManage unregistervm "Ubuntu for Chumachenko2" --delete-all
