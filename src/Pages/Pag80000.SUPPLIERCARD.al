namespace missy.missy;

page 80000 SUPPLIERCARD
{
    ApplicationArea = All;
    Caption = 'SUPPLIERCARD';
    PageType = Card;
    SourceTable = SUPPLIER;
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("Vendor Buffer NO"; Rec."Vendor Buffer NO")
                {
                    ToolTip = 'Specifies the value of the Vendor Buffer NO field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field("Business Registration"; Rec."Business Registration")
                {
                    ToolTip = 'Specifies the value of the Business Registration field.', Comment = '%';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                }
                field("Postal Code"; Rec."Postal Code")
                {
                    ToolTip = 'Specifies the value of the Postal Code field.', Comment = '%';
                }
                field("Contact Name "; Rec."Contact Name ")
                {
                    ToolTip = 'Specifies the value of the Contact Name field.', Comment = '%';
                }
                field("Contact Email"; Rec."Contact Email")
                {
                    ToolTip = 'Specifies the value of the Contact Email field.', Comment = '%';
                }
                field("Contact Phone NO"; Rec."Contact Phone NO")
                {
                    ToolTip = 'Specifies the value of the Contact Phone NO field.', Comment = '%';
                }
                field(Country; Rec.Country)
                {
                    ToolTip = 'Specifies the value of the Country field.', Comment = '%';
                }
                field(County; Rec.County)
                {
                    ToolTip = 'Specifies the value of the County field.', Comment = '%';
                }
                field("County Name"; Rec."County Name")
                {
                    ToolTip = 'Specifies the value of the County Name field.', Comment = '%';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.', Comment = '%';
                }
            }
        }
    }
}
