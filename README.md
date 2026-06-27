# Reg_interface

Minimalistic register interface for the different buses endpoints. Not targetted to any "long distance" applicatives buses.

This protocol is designed to be as simple as possible, and not provide any transfer features. In fact, the only mandatory signals are DATA and VALID.
All other are optionnal.

## Signals list :

| Name  |   Width    | Required | Description                                                                                                |
| :---: | :--------: | :------: | :--------------------------------------------------------------------------------------------------------- |
| data  | DATA_WIDTH |    Y     | The data bus to be used. Direction is fixed depending on the context.                                      |
| valid |     1      |    Y     | Indicate that the data is valid to be used. The data is sampled on rising edge if valid = '1'              |
| ready |     1      |    N     | Indicate that the device below is not ready. Output regs won't change. Data loss if hold low for too long. |
| addr  | ADDR_WIDTH |    N     | Used to address a specific offset within the structure. Only applicable for the SRAM based clients.        |


