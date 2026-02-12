/// <summary>
/// Defines scanned MDE values.
/// </summary>
/// Modules: [pmde]
enum 5079216 "BET FN MDE Scanned Value"
{
    Extensible = true;
    Access = Public;

    /// <summary>
    /// Scanned value was wrong.
    /// </summary>
    value(0; Error)
    {
        Caption = 'Error';
    }

    /// <summary>
    /// Scanned value is a WAH.
    /// </summary>
    value(1; WAH)
    {
        Caption = 'WAH';
    }

    /// <summary>
    /// Scanned value is a bin.
    /// </summary>
    value(2; Bin)
    {
        Caption = 'Bin Code';
    }

    /// <summary>
    /// Scanned value is an EAN.
    /// </summary>
    value(3; EAN)
    {
        Caption = 'GTIN Code';
    }

    /// <summary>
    /// Scanned value is a location.
    /// </summary>
    value(4; Location)
    {
        Caption = 'Location Code';
    }

    /// <summary>
    /// Scanned value is a quantity.
    /// </summary>
    value(5; Quantity)
    {
        Caption = 'Quantity';
    }

    /// <summary>
    /// Scanned value is a package.
    /// </summary>
    value(6; Package)
    {
        Caption = 'Package No.';
    }

    /// <summary>
    /// Scanned value is a warehouse receipt.
    /// </summary>
    value(7; "Whse. Receipt")
    {
        Caption = 'Warehouse Receipt No.';
    }

    /// <summary>
    /// Scanned value is a picking trolley.
    /// </summary>
    value(8; "Picking Trolley")
    {
        Caption = 'Picking Trolley No.';
    }

    /// <summary>
    /// Scanned value is a container.
    /// </summary>
    value(9; Container)
    {
        Caption = 'Container No.';
    }
}