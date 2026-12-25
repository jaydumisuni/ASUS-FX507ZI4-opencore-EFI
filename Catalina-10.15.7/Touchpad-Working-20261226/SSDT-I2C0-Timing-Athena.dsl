DefinitionBlock ("", "SSDT", 2, "ATHENA", "I2C0TIM", 1)
{
    External (\USTP, FieldUnitObj)
    External (\_SB.PC00.I2C0, DeviceObj)
    // Firmware defines SSCN/FMCN only when USTP is nonzero.
    // Supply the upstream Alder Lake defaults only in the complementary case.
    If (CondRefOf (\USTP))
    {
        If (LNot (\USTP))
        {
            Scope (\_SB.PC00.I2C0)
            {
                Method (SSCN, 0, NotSerialized)
                {
                    Return (Package (3) { 552, 652, 6 })
                }
                Method (FMCN, 0, NotSerialized)
                {
                    Return (Package (3) { 100, 200, 6 })
                }
            }
        }
    }
}
