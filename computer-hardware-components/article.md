# Describing some important hardware concepts for cyber security

## CPU or Processor
Among the most important and spoken parts of a computer architecture is the CPU or central processing unit, composed of a arithmetic logic unit (ALU), Register file and Cached memory among others the central processing unit of the computer performs many calculations to allow us to use a computer and is seen as the brains of teh computer by many. One relevant part of the CPU is its instruction set architecture (ISA) this is a set of instructions that define the logic a CPU will use when translating low-level languages such as assembly to machine code that the computer can execute, this information is imperative when running some programs on your computer. (ref: FRANCHITTI, 2024)

An important characteristic of the CPU is it's cache memory, this type of memory is very volatile and cannot contain as much information as higher layers of memory can but it makes up for that in speed and so whenever the CPU runs instructions it saves data in the cache memory or SRAM (static random access memory)

## DRAM
The cache memory from the CPU is very fast but also expensive and limited in size, that means the computer will need to store more data that the CPU will eventualy need to run operations, that is the job of the DRAM (dynamic random access memory). The DRAM is a layer 2 memory, that is connected directly to the CPU via a BUS connection, it is also a volatile memory but it has a much larger size than SRAM. It consists of a series of small capacitors that hold a charge to represent bits (no charge = 0, charged = 1) and circuitry responsible for recharging capacitors that begin to lose charge, and handle transport logic among other functionalities (ref: FRANCHITTI, 2024)

In a security context DRAM is a major interest, because it usually will store important information, leaking it's contents can result confidential information disclosure and altering the memory content can impact on the flow of operations the computer will make, giving improper access to system features. One such case is the rowhammer attack in which continually accessing a row in the memory can cause a neighbour to flip it's bit (SEABORN; DULLIEN, 2015), therefore understanding DRAM and it's features and characteristics is crucial on cybersecurity.

## References
FRANCHITTI, Jean-Claude. 5.1 Computer Systems Organization. In: FRANCHITTI, Jean-Claude. Introduction to Computer Science. Houston: OpenStax, 2024. Disponível em: https://openstax.org/books/introduction-computer-science/pages/5-1-computer-systems-organization. Acesso em: 26 nov. 2026.

SEABORN, Mark; DULLIEN, Thomas. Exploiting the DRAM rowhammer bug to gain kernel privileges. Project Zero, 9 mar. 2015. Disponível em: https://projectzero.google/2015/03/exploiting-dram-rowhammer-bug-to-gain.html. Acesso em: 8 dez. 2026.