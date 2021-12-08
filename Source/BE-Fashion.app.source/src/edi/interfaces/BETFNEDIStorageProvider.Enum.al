/// <summary>
/// Defines available EDI storage provider.
/// 
/// Modules: [edi]
/// </summary>
enum 5079221 "BET FN EDI Storage Provider" implements "BET FN EDI Storage"
{
    Extensible = true;
#if ONPREM
    DefaultImplementation = "BET FN EDI Storage" = "BET FN EDI On-Premises Storage";
#endif
    UnknownValueImplementation = "BET FN EDI Storage" = "BET FN EDI Unknown Storage";

#if ONPREM
    /// <summary>
    /// The default EDI storage provider (store files On-Premises).
    /// </summary>
    value(0; "On-Premises")
    {
        Caption = 'On-Premises';
        Implementation = "BET FN EDI Storage" = "BET FN EDI On-Premises Storage";
    }
#endif
}