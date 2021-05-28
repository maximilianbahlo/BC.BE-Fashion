#if ONPREM
/// <summary>
/// [fashion-documents]
/// </summary>
enum 5079208 "BET FN Fashion Doc. Storage Type"
{
    Extensible = true;

    value(0; Embedded)
    {
        Caption = 'Embedded';
    }
    value(1; External)
    {
        Caption = 'External';
    }

}
#endif