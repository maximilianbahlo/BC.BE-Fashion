/// <summary>
/// Represents the entity types for EDI messages. 
/// This enum is used in multiple fields, such as "Message Receiver Type INVOIC", 
/// with specific restrictions on allowed values depending on the context.
/// </summary>
enum 5079348 "BET FN EDI Message Entity Type"
{
    Caption = 'EDI Message Entity Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Customer)
    {
        Caption = 'Customer';
    }
    value(2; Vendor)
    {
        Caption = 'Vendor';
    }
    value(3; "Own GLN")
    {
        Caption = 'Own GLN';
    }
}