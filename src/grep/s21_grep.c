#include <getopt.h>
#include <regex.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define SIZE 1024
#define MAX_MATCHES 20

typedef struct {
  int e;  // шаблон
  int i;  // игнорирует значение регистра
  int v;  // инвертирует смысл поиска соответсвий
  int c;  // выводит только совпадающие строки
  int l;  // вывод только совпадающих файов
  int n;  // номер строки из файла
  int h;  // выводит совпадающие строки без имен файлов
  int s;  // подавляет сообщения об ошибках
  int f;  // получает регулярные выражения
  int o;  // только совпадающие части совпавшей строки
  int error;
} flags;

typedef struct {
  char *path;
  int count_files;
  int count_pattern;
} grep_values;

int parser(int argc, char *argv[], flags *flag, grep_values *value,
           char pattern[SIZE][SIZE]);
void grep(grep_values value, flags flag, char pattern[SIZE][SIZE]);
int find_pattern(int opt_ind, char *argv[], char patterns[SIZE][SIZE]);
void f(char *path, char pattern[SIZE][SIZE], grep_values *value);
void flag_c_l(grep_values value, flags flag, int count_matched_lines);
void flag_o(char *start_point, regex_t preg);
void printing_strings(grep_values value, flags flag, int count_lines,
                      char *string);

int main(int argc, char *argv[]) {
  char patterns[SIZE][SIZE] = {
      0};  // Объявление и инициализация двумерного массива patterns
  int opt_ind = 0;  // Инициализация переменной opt_ind
  flags option = {0};  // Инициализация структуры option
  grep_values value = {0};  // Инициализация структуры value

  int file_location = 0;  // Инициализация переменной file_location
  opt_ind = parser(
      argc, argv, &option, &value,
      patterns);  // Вызов функции parser для определения значения opt_ind

  if (argc >= 3 && option.error != 1 && opt_ind != argc) {
    file_location = find_pattern(
        opt_ind, argv, patterns);  // Вызов функции find_pattern для определения
                                   // значения file_location
    while (file_location < argc) {
      if (argv[file_location + 1] != NULL) {
        value.count_files = value.count_files + 1;
      }
      value.path = argv[file_location];  // Присвоение переменной path значения
                                         // argv[file_location]
      grep(value, option, patterns);  // Вызов функции grep с передачей
                                      // аргументов value, option и patterns
      file_location++;  // Увеличение значения file_location на 1
    }
  }
}

int find_pattern(int opt_ind, char *argv[], char patterns[SIZE][SIZE]) {
  int file_location = 0;  // Инициализация переменной file_location
  if (*patterns[0] == 0) {
    file_location =
        opt_ind +
        1;  // Присвоение переменной file_location значения opt_ind + 1
    strcpy(patterns[0],
           argv[optind]);  // Копирование значения argv[optind] в patterns[0]
  } else {
    file_location =
        opt_ind;  // Присвоение переменной file_location значения opt_ind
  }
  return file_location;  // Возврат значения file_location
}

int parser(int argc, char *argv[], flags *flag,
           grep_values *value,  // Функция parser принимает аргументы командной
                                // строки, флаги и шаблоны поиска
           char patterns[SIZE][SIZE]) {
  int opt = 0;
  opterr = 0;  // Отключаем вывод сообщений об ошибках

  while (
      (opt = getopt_long(argc, argv, "e:ivclnhsf:o", NULL, NULL)) !=
      -1) {  // Цикл обработки аргументов командной строки с помощью getopt_long
    switch (opt) {
      case 'e':  // Если задан флаг -e, то добавляем шаблон поиска в массив
        while (*patterns[value->count_pattern] != 0) {
          value->count_pattern = value->count_pattern + 1;
        }
        strcpy(patterns[value->count_pattern], optarg);
        value->count_pattern = value->count_pattern + 1;
        flag->e = 1;
        break;
      case 'i':
        flag->i = 1;
        break;
      case 'v':
        flag->v = 1;
        break;
      case 'c':
        flag->c = 1;
        break;
      case 'l':
        flag->l = 1;
        break;
      case 'n':
        flag->n = 1;
        break;
      case 'h':
        flag->h = 1;
        break;
      case 's':
        flag->s = 1;
        break;
      case 'f':
        while (*patterns[value->count_pattern] != 0) {
          value->count_pattern = value->count_pattern + 1;
        }
        f(optarg, patterns,
          value);  //  Вызываем функцию f для обработки файла
        flag->f = 1;  // Устанавливаем флаг -f
        break;
      case 'o':  // Если задан флаг -o, то устанавливаем соответствующий флаг
        flag->o = 1;
        break;
      case '?':  // Если введен некорректный аргумент, то устанавливаем флаг
                 // ошибки
        flag->error = 1;
        break;
    }
  }
  return optind;  // Возвращаем индекс первого необработанного аргумента
}

void grep(grep_values value, flags flag, char pattern[SIZE][SIZE]) {
  FILE *filename;
  char string[SIZE] = " ";
  int count_lines = 0;          // Счетчик строк в файле
  int count_matched_lines = 0;  // Счетчик совпадающих строк

  int comp_flag1 = REG_EXTENDED;  // Флаг для регулярного выражения

  int stop = 0;  // Флаг для прекращения поиска

  int result_regex = 243;  // Результат выполнения регулярного выражения
  regex_t preg;

  if (flag.v == 1 || flag.c == 1 || flag.l == 1)
    flag.o = 0;  // Если установлены флаги -v, -c или -l, то флаг -o неактивен

  if (access(value.path, F_OK) == 0) {  // Проверка доступности файла
    filename = fopen(value.path, "r");

    if (value.count_pattern == 0 && flag.e == 0 && flag.f == 0)
      value.count_pattern =
          1;  // Если нет заданных паттернов и не установлены флаги -e или -f,
              // то устанавливается значение 1 для count_pattern
    if (flag.i == 1)
      comp_flag1 = REG_ICASE;  // Если установлен флаг -i, то устанавливается
                               // флаг REG_ICASE для регистронезависимого поиска

    while ((fgets(string, SIZE, filename)) && (stop == 0)) {
      int findline = 0;  // Флаг для обозначения нахождения строки
      count_lines++;  // Увеличиваем счетчик строк
      int pattern_no_match = 0;  // Объявление переменной pattern_no_match

      if (strchr(string, '\n') == NULL)
        strcat(string,
               "\n");  // Добавляем символ новой строки, если отсутствует

      for (int i = 0; i < value.count_pattern; i++) {
        int match = 0;  // Флаг для обозначения совпадения

        regcomp(&preg, pattern[i],
                comp_flag1 | REG_NEWLINE);  // Компиляция регулярного выражения
        result_regex = regexec(
            &preg, string, 0, NULL,
            0);  // Выполнение регулярного выражения на строке(сам поиск)

        if (result_regex == 0 && flag.v == 0)
          match = 1;  // Если регулярное выражение совпало и не установлен флаг
                      // -v, то устанавливаем флаг совпадения

        if (result_regex == REG_NOMATCH && flag.v == 1) {
          pattern_no_match++;  // Увеличиваем счетчик несовпадающих паттернов
          if (pattern_no_match == value.count_pattern)
            match = 1;  // Если все паттерны не совпали, то устанавливаем флаг
                        // совпадения
        }
        if (flag.l == 1 && match == 1 && flag.c == 0) {
          printf("%s\n", value.path);  // Если установлен флаг -l и есть
                                       // совпадение, выводим путь
          match = 0;
          stop = 1;  // Устанавливаем флаг прекращения поиска
        }
        if (flag.c == 1 && match == 1) {
          count_matched_lines++;  // Увеличиваем счетчик совпадающих строк
          match = 0;
        }
        if (findline == 0 && match == 1) {
          printing_strings(value, flag, count_lines, string);  // Выводим строку
          findline++;
        }
        if (flag.o == 1) {
          flag_o(string, preg);  // Выводим подстроки, соответствующие
                                 // регулярному выражению
        }
        regfree(&preg);  // Освобождаем память от скомпилированного регулярного
                         // выражения
      }
    }
    if (flag.c == 1) {
      flag_c_l(
          value, flag,
          count_matched_lines);  // Выводим результат подсчета совпадающих строк
    }
    fclose(filename);
  } else if (flag.s == 0) {
    fprintf(stderr, "Нет файла: %s\n",
            value.path);  // Выводим сообщение об ошибке отсутствия файла
  }
}

void f(char *path, char pattern[SIZE][SIZE], grep_values *value) {
  FILE *filename;  //чтение строк из файла и запись их в массив
  int lenght = 0;
  if (access(path, F_OK) == 0) {
    filename = fopen(path, "r");
    while (!feof(filename)) {
      fgets(pattern[value->count_pattern], SIZE, filename);
      lenght = strlen(pattern[value->count_pattern]);

      if (pattern[value->count_pattern][0] != '\n' &&
          pattern[value->count_pattern][lenght - 1] == '\n') {
        pattern[value->count_pattern][lenght - 1] = '\0';
      }
      value->count_pattern = value->count_pattern + 1;
    }
    fclose(filename);
  } else {
    printf("error file");
  }
}

void flag_c_l(grep_values value, flags flag, int count_matched_lines) {
  if (value.count_files >= 1 && flag.h == 0) {
    printf("%s:", value.path);
  }
  if (flag.l == 0) {
    printf("%d\n", count_matched_lines);  // вывод количества совпадающих строк
  } else if (flag.l == 1) {
    if (count_matched_lines > 0) {
      printf("1\n");  // вывод наличия совпадений
      printf("%s\n", value.path);  //вывод пути к value.path
    } else {
      printf("0\n");  //если совпадающих строк нет, то выводим 0
    }
  }
}

void printing_strings(grep_values value, flags flag, int count_lines,
                      char *string) {
  if (value.count_files >= 1 && flag.h == 0) printf("%s:", value.path);  //вывод
  if (flag.n == 1) printf("%d:", count_lines);  //вывод номера строки
  if (flag.o == 0) printf("%s", string);        //вывод строки
}

void flag_o(char *string, regex_t preg) {
  regmatch_t pmatch[1];  //символы совпадения на символ DEL
  while (regexec(&preg, string, 1, pmatch, 0) == 0) {
    for (int j = 0; j < pmatch->rm_eo; j++) {
      if (j >= pmatch->rm_so) {
        printf("%c", string[j]);
      }
      string[j] = 127;  // 127 символ - DEL
    }
    printf("\n");
  }
}
