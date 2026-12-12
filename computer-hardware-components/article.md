# Describing some important hardware concepts for cyber security

## CPU or Processor
Among the most important and spoken parts of a computer architecture is the CPU or central processing unit, composed of a arithmetic logic unit (ALU), Register file and Cached memory among others the central processing unit of the computer performs many calculations to allow us to use a computer and is seen as the brains of teh computer by many. One relevant part of the CPU is its instruction set architecture (ISA) this is a set of instructions that define the logic a CPU will use when translating low-level languages such as assembly to machine code that the computer can execute, this information is imperative when running some programs on your computer. (ref: FRANCHITTI, 2024)

An important characteristic of the CPU is it's cache memory, this type of memory is very volatile and cannot contain as much information as higher layers of memory can but it makes up for that in speed and so whenever the CPU runs instructions it saves data in the cache memory or SRAM (static random access memory)

## DRAM
The cache memory from the CPU is very fast but also expensive and limited in size, that means the computer will need to store more data that the CPU will eventualy need to run operations, that is the job of the DRAM (dynamic random access memory). The DRAM is a layer 2 memory, that is connected directly to the CPU via a BUS connection, it is also a volatile memory but it has a much larger size than SRAM. It consists of a series of small capacitors that hold a charge to represent bits (no charge = 0, charged = 1) and circuitry responsible for recharging capacitors that begin to lose charge, and handle transport logic among other functionalities (ref: FRANCHITTI, 2024)

In a security context DRAM is a major interest, because it usually will store important information, leaking it's contents can result confidential information disclosure and altering the memory content can impact on the flow of operations the computer will make, giving improper access to system features. One such case is the rowhammer attack in which continually accessing a row in the memory can cause a neighbour to flip it's bit (SEABORN; DULLIEN, 2015), therefore understanding DRAM and it's features and characteristics is crucial on cybersecurity.

## Storage

Volatile memory requires constant electrical availability to keep its values coherent; however, this is an impossible scenário to maintain in everyday systems; hence, we need a more persistent type of memory. Persistent memory comes mainly in two types so far: the Solid State Drive (SSD) and the Hard Disk Drive (HDD); the SSD uses MOSFET transistors to keep a cell charged without a continuous power source (ELECTROBOOM, 2024), if certain conditions are met. The HDD works by using a laterally moving arm to imprint small polarity changes on a rotating magnetic disk. Between the two of them, the HDD is much cheaper to create and generally takes up more space; however, the SSD is much faster since it has no moving parts and it has been taking more and more space in the market as a primary storage solution (ref: FRANCHITTI, 2024), which is not to say that the HDD is useless; archive storage still benefits from the HDD properties since it does not require frequent access and it can be batch loaded. In a security context, understanding what type of storage, size, and what type of file system is configured is crucial.

## Motherboard and Peripherals
Orchestrating the connection between the components is the motherboard and all the circuitry necessary to allow data to transit between them, most of the industry will use the Peripheral Component Interconnect (PCI) and PCIe standard, this a very basicly a series os buses and controllers that allow data transit, the e in PCIe stands for express which in simple terms means that the connection has a dedicated bus for that component only whereas the PCI will allow different components to share a bus. The PCI interface can give us a great deal of information on the hardware and firmware installed on a computer (DELL, 2026). 

## Externals
Most Computers will allow hardware extension via external ports, ports like Universal Serial Bus USB that provide a plug and play extension for a series of other devices from new storage to I/O devices (MICROSOFT, 2025), understanding how to identify and manipulate this devices is of most importance on a security context as is not always that we will have physycal access to our machines .

## References
FRANCHITTI, Jean-Claude. 5.1 Computer Systems Organization. In: FRANCHITTI, Jean-Claude. Introduction to Computer Science. Houston: OpenStax, 2024. Disponível em: https://openstax.org/books/introduction-computer-science/pages/5-1-computer-systems-organization. Acesso em: 26 nov. 2026.

SEABORN, Mark; DULLIEN, Thomas. Exploiting the DRAM rowhammer bug to gain kernel privileges. Project Zero, 9 mar. 2015. Disponível em: https://projectzero.google/2015/03/exploiting-dram-rowhammer-bug-to-gain.html. Acesso em: 8 dez. 2026.

DELL. What are PCI and PCI Express and what is a PCIe slot. *Dell Support*, 3 set. 2026. Disponível em: https://www.dell.com/support/kbdoc/en-us/000123517/what-is-pci-and-pci-express-kb-article-161614. Acesso em: 12 dez. 2026.

ELECTROBOOM. This CHIP Changed the WORLD! MOSFET (ElectroBOOM101 - 012). [Vídeo]. YouTube, 18 out. 2024. Disponível em: https://www.youtube.com/watch?v=lyfx8CL7AkI. Acesso em: 12 dez. 2026.

MICROSOFT. Universal Serial Bus (USB). *Microsoft Learn*, 29 maio 2025. Disponível em: https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/. Acesso em: 12 dez. 2026.
