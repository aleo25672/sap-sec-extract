@EndUserText.label: 'Kernel information'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_KERNEL_QUERY'
define custom entity ZEVO_C_KERNEL
{
  key SystemId           : abap.char(8);
  key ApplicationServer  : abap.char(32);
      KernelRelease      : abap.string(0);
      KernelPatchLevel   : abap.string(0);
      CompiledOn         : abap.string(0);
      CompiledAt         : abap.string(0);
      DatabaseLibrary    : abap.string(0);
}
