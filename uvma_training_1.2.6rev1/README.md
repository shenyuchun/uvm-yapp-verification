# UVM Training Labs - Version 1.2.6 Rev1

This repository contains a comprehensive set of UVM (Universal Verification Methodology) training labs designed to teach SystemVerilog verification concepts progressively from basic data structures to advanced register modeling.

## Overview

The training consists of 11 hands-on labs that build upon each other, starting with basic SystemVerilog concepts and progressing to complete UVM testbench development. Each lab includes both starting templates and complete solutions.

## Lab Structure

### Lab 01 - Data Structures (`lab01_data`)
**Objective**: Introduction to SystemVerilog data types and basic verification concepts
- Learn SystemVerilog data types (bit, logic, byte, int, etc.)
- Understand packed and unpacked arrays
- Practice with structures and unions
- Introduction to randomization concepts

**Files**:
- `sv/` - SystemVerilog source files
- `tb/` - Testbench files

### Lab 02 - Test Development (`lab02_test`)
**Objective**: Basic test development and simulation concepts
- Writing basic SystemVerilog tests
- Understanding simulation flow
- Test organization and structure

**Note**: Solution available in `.solutions/lab02_test/`

### Lab 03 - UVM Component Development (`lab03_uvc`)
**Objective**: Introduction to UVM components and basic UVC (UVM Verification Component) structure
- Understanding UVM component hierarchy
- Creating basic UVM components (driver, monitor, agent)
- UVM factory concepts
- Basic UVM messaging

**Files**:
- `sv/` - UVM component source files
- `tb/` - Testbench integration files

### Lab 04 - Factory Pattern (`lab04_factory`)
**Objective**: Deep dive into UVM factory methodology
- UVM factory registration and creation
- Factory overrides and polymorphism
- Type and instance overrides
- Best practices for factory usage

**Note**: Solution available in `.solutions/lab04_factory/`

### Lab 05 - Sequence Development (`lab05_seq`)
**Objective**: UVM sequence and sequencer concepts
- Creating UVM sequences
- Sequence item development
- Sequencer configuration and usage
- Sequence layering and reuse

**Note**: Solution available in `.solutions/lab05_seq/`

### Lab 06 - Virtual Interface (`lab06_vif`)
**Objective**: Virtual interface concepts and implementation
- Understanding virtual interfaces in UVM
- Interface-based communication
- Connecting virtual interfaces to components
- Signal-level interaction

**Files**:
- `sv/` - Virtual interface implementations
- `tb/` - Testbench with virtual interface usage

### Lab 07 - Integration (`lab07_integ`)
**Objective**: Complete testbench integration
- Integrating all UVM components
- Environment configuration
- Test execution and debugging
- Complete verification flow

**Note**: Solution available in `.solutions/lab07_integ/`

### Lab 08 - Multi-Component Sequences (`lab08_mcseq`)
**Objective**: Advanced sequence concepts with multiple components
- Coordinating sequences across multiple agents
- Virtual sequences
- Sequence synchronization
- Complex stimulus generation

**Note**: Solution available in `.solutions/lab08_mcseq/`

### Lab 09 - Scoreboards (Multiple Variants)
**Objective**: Verification checking and scoreboard implementation

#### Lab 09A (`lab09_sba`)
- Basic scoreboard concepts
- Transaction comparison
- Pass/fail checking

#### Lab 09B (`lab09_sbb`)
- Advanced scoreboard features
- Multiple comparison methods

#### Lab 09C (`lab09_sbc`)
- Scoreboard optimization
- Performance considerations

#### Lab 09D (`lab09_sbd`)
- Complex scoreboard scenarios
- Error handling and reporting

**Files**:
- `sv/` - Scoreboard implementations (lab09_sba only has sv/ in main directory)

### Lab 10 - Coverage (`lab10_cover`)
**Objective**: Functional coverage implementation
- SystemVerilog coverage concepts
- Covergroups and coverpoints
- Cross coverage
- Coverage-driven verification
- Coverage analysis and closure

**Note**: Solution available in `.solutions/lab10_cover/`

### Lab 11 - Register Model
**Objective**: UVM register model implementation and integration

#### Lab 11A - Register Model Generation (`lab11a_rm_gen`)
- Register model generation from specifications
- Understanding register abstraction layers
- Register model structure and hierarchy

**Files**:
- `README.txt` - Detailed instructions
- `yapp_router_regs.xml` - Register specification file

#### Lab 11B - Register Model Integration (`lab11b_rm_integ`)
- Integrating register model with testbench
- Register sequences and tests
- Front-door and back-door access
- Register coverage and checking

**Files**:
- `tb/` - Testbench with register model integration

## Supporting Components

### Router RTL (`router_rtl`)
- `yapp_router.sv` - RTL implementation used across labs

### Verification IP Components

#### YAPP Protocol (`yapp`)
- Complete YAPP (Yet Another Packet Protocol) UVC
- Used as reference implementation

#### HBUS Interface (`hbus`)
- Host bus interface verification component
- Register access interface
- **Files**: `docs/`, `sv/`, `tb/`
- **Documentation**: `PACKAGE_README.txt`

#### Channel Interface (`channel`)
- Channel-based communication verification component
- **Files**: `docs/`, `sv/`, `tb/`
- **Documentation**: `PACKAGE_README.txt`

#### Clock and Reset (`clock_and_reset`)
- Clock and reset generation utilities
- **Files**: `sv/`, `tb/`

### Router Implementation (`router`)
- Complete router implementation and verification environment

## Getting Started

### Prerequisites
- SystemVerilog/UVM compatible simulator (VCS, Questa, Xcelium, etc.)
- Basic knowledge of digital design and verification concepts

### Installation Test
Navigate to `test_install/` directory: