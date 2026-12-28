# NFlow FMI import


    
The NFlow FMI module imports Functional Mock-up Units (FMUs) that follow the FMI 3.0 standard and runs them as Co-Simulation or Model Exchange components.

    
NFlow is currently released as **1.0.0-beta.1**: it is functional and tested, but details of its interfaces and file format may still evolve based on feedback.

    
It reads the model description of an FMU, exposes its variables and interfaces, and either drives a fixed-step Co-Simulation (the FMU owns its solver) or integrates a Model Exchange FMU with NFlow's own solver, recording the FMU outputs over time.

    
Functions accept either a **.fmu** archive or an already-extracted FMU directory. Archives are unpacked with a ZIP-slip-hardened extractor into a temporary directory that is removed automatically.

    
The same import also backs two blocks in the NFlow editor (category **FMI**): an **FMU (CS)** block (Co-Simulation) and an **FMU (ME)** block (Model Exchange, whose continuous states join the diagram's global solver). Drop a block, click **Browse FMU...** to pick a **.fmu**, and its input and output ports are configured automatically from the model description. Ready-to-open demo diagrams for several reference FMUs (VanDerPol, BouncingBall, Dahlquist, StateSpace, Feedthrough) ship in the module **examples** directory.

    
| Area | Main entries |
| --- | --- |
| Model description | **NFlow.fmi.info** |
| Co-Simulation | **NFlow.fmi.coSimulate** |
| Model Exchange | **NFlow.fmi.modelExchange** |
| Modelica bridge | **NFlow.modelica.info**, **NFlow.modelica.configure**, **NFlow.modelica.toFmu** |
| FMU import assistant | **NFlow.fmi.toBlock** |
| Building from sources | **NFlow.fmi.build** |


    
The **FMU import assistant** (**NFlow.fmi.toBlock**) turns any FMU into a native-looking nflow block -- input and output ports from the model description, parameters, and the FMU icon -- ready to drop into a library. It pairs with the Modelica bridge: **NFlow.modelica.toFmu** produces an FMU, **NFlow.fmi.toBlock** wraps it as a block.

    
The **Modelica bridge** lets an nflow model include a **modelica** block that references a Modelica model. At simulation time the model is compiled to an FMU with a user-installed **OpenModelica** and imported through the FMI path above, so physical (acausal) Modelica models simulate alongside ordinary blocks. **NFlow.modelica.info** and **NFlow.modelica.configure** report and select the OpenModelica used; **NFlow.modelica.toFmu** performs the compilation. Worked examples (RC, RLC, mass-spring-damper) ship in the module **examples/modelica** directory.

    
**Prerequisite:** the Modelica bridge is the only part of this module that needs an external tool. OpenModelica is **not bundled** with Nelson; install it yourself (from the OpenModelica project), and make sure the install is complete enough to export FMUs -- it must provide the FMI export runtime under **share/omc/runtime/c/fmi**, which a minimal install may omit. nflow auto-detects OpenModelica from, in order, a path set with **NFlow.modelica.configure**, the **NELSON_OPENMODELICA_HOME** and **OPENMODELICAHOME** environment variables, the standard install directories, then **PATH**. Run **NFlow.modelica.info** to check whether a usable OpenModelica is found. The rest of the module (FMU import, Co-Simulation, Model Exchange) needs no external tool.

  

## Functions

- [NFlow.fmi.build](NFlow.fmi.build.md) - Compile the C sources of an FMU for this platform.
- [NFlow.fmi.coSimulate](NFlow.fmi.coSimulate.md) - Run a fixed-step Co-Simulation of an FMI 2.0 or 3.0 FMU.
- [NFlow.fmi.info](NFlow.fmi.info.md) - Read the model description of an FMI 2.0 or 3.0 FMU.
- [NFlow.fmi.modelExchange](NFlow.fmi.modelExchange.md) - Import and integrate an FMI 2.0 or 3.0 Model Exchange FMU.
- [NFlow.fmi.toBlock](NFlow.fmi.toBlock.md) - Turn an FMU into a native nflow block manifest.
- [NFlow.modelica.configure](NFlow.modelica.configure.md) - Set or query the OpenModelica used by the nflow Modelica bridge.
- [NFlow.modelica.info](NFlow.modelica.info.md) - Report the OpenModelica used by the nflow Modelica bridge.
- [NFlow.modelica.toFmu](NFlow.modelica.toFmu.md) - Compile a Modelica model to an FMU with OpenModelica.

