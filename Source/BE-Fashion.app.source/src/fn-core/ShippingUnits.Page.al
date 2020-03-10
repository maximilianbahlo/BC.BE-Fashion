page 5407698 "Shipping Units"
{
    Caption = 'Shipping Units';
    PageType = List;
    SourceTable = "Shipping Unit";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Length (inside) cm"; "Length (inside) cm")
                {
                }
                field("Width (inside) cm"; "Width (inside) cm")
                {
                }
                field("Height (inside) cm"; "Height (inside) cm")
                {
                }
                field("Weight kg"; "Weight kg")
                {
                }
                field(Volume; Volume)
                {
                }
                field("Type of Calculation"; "Type of Calculation")
                {
                }
                field("Basis of Calculation"; "Basis of Calculation")
                {
                }
            }
        }
    }

    actions
    {
    }
}

