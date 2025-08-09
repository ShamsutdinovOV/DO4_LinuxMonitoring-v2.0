## Part 1. Установка Prometheus <br/>
   * - Устанавливаем Prometheus. <br/>
```sh
$ sudo apt install prometheus
```
   * - Запустим Prometheus и проверим статус: <br/>
```sh
$ sudo systemctl start prometheus
```
   * - Должно выглядить вот так: <br/>


![установка Prometheus](png/1.png)


   * - Получаем доступ к веб-интерфейсу для Prometheus. <br/>
   * - Пробрасываем порт 9090 на локальной машине <br/>
```sh
$ ssh -L 9090:localhost:9090 guetta@localhost -p 2022
```
![веб интерфейс](png/2.png)
![веб интерфейс](png/3.png)

    

## Part 2. Установка Grafana. <br/>
    
   * - Устанавливаем Grafana. Вводим поочередно команды: <br/>

```sh
wget https://dl.grafana.com/oss/release/grafana_10.4.1_amd64.deb
sudo dpkg -i grafana_*.deb
sudo apt --fix-broken install
sudo systemctl enable --now grafana-server
```
   * - Затем запускаем сервис и добавляем его в автозагрузку: <br/>

```sh
sudo systemctl start grafana-server
sudo systemctl enable grafana-server
```

   * - Добавляем порт Grafana 3000 в исключения брандмауэра: <br/>

```sh
ufw allow 3000/tcp
```

   * - Пробрасываем порт 3000 на локальной машине для доступа к веб-интерфейсу <br/>
```sh
$ ssh -L 3000:localhost:3000 guetta@localhost -p 2022
```

![веб интерфейс Графана](png/4.png)

   * - Выбираем в качестве источника данных prometheus (Connection - Add Connection - Prometheus - Add new data source). <br/>
   * -  Указываем имя и URL (localhost:9090). Сохраняем и переходим в дашборд, где добавляем метрики с  помощью редактора. <br/>
  

```sh
100 - (avg by(instance) (irate(node_cpu_seconds_total{instance="localhost:9100"}[5m]))) * 100 //Код метрики отображения ЦПУ
node_memory_MemFree_bytes{instance="localhost:9100" / (1024^3)                                //Код метрики доступной оперативной памяти
node_filesystem_avail_bytes{instance="localhost:9100", mountpoint="/"} / (1024^3)             //Код метрики отображения свободного места
rate(node_disk_reads_completed_total{instance="localhost:9100", device="sda"}[5m])            //Код метрики отображения кол-ва операций ввода/вывода на жестком диске
```

 ![Метрики](png/5.png)

   * - Запускаем скрипт из части 2 и видим увеличение показателей:

![Состояние систеы после запуска скрипта](png/6.png)

   * - Установим утилиту stress и протестируем систему посмотрев реузльтат в Графане:

 ```sh
$ sudo apt install stress
$ sudo stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s
```  
![Тест системы](png/7.png)
![Состояние систеы после запуска stress](png/8.png)


