/// <summary>
/// Defines the available DHL receiver types.
/// </summary>
enum 5079218 "BET FN DHL Receiver Type"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// Ship-to address.
    /// </summary>
    value(0; Address)
    {
        Caption = 'Address';
    }

    /// <summary>
    /// Ship-to Packstation.
    /// </summary>
    value(1; Packstation)
    {
        Caption = 'Packstation';
    }

    /// <summary>
    /// Ship-to Post Office.
    /// </summary>
    value(2; "Post Office")
    {
        Caption = 'Post Office';
    }

    /// <summary>
    /// Ship-to Parcel Shop.
    /// </summary>
    value(3; "Parcel Shop")
    {
        Caption = 'Parcel Shop';
    }
}
