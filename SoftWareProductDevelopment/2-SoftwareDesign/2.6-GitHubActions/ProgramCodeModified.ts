/**
 * Програмний модуль ПП SafeEngineer-Sleep-Respect.
 * Виводить у термінал назву програмного продукту.
 */
var productName: any = 'SafeEngineer-Sleep-Respect'

function printProductName(name: string): void {
  if (name == "") { return }
  console.log("Програмний продукт: " + name);
}

printProductName(productName)
