table 80000 SUPPLIER
{
    Caption = 'SUPPLIER';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Vendor Buffer NO"; Text[58])
        {
            Caption = 'Vendor Buffer NO';
        }
        field(2; Name; Text[68])
        {
            Caption = 'Name';
        }
        field(3; "Business Registration"; Text[58])
        {
            Caption = 'Business Registration';
        }
        field(4; Address; Code[20])
        {
            Caption = 'Address';
        }
        field(5; "Postal Code"; Code[20])
        {
            Caption = 'Postal Code';
        }
        field(6; "Contact Name "; Text[68])
        {
            Caption = 'Contact Name ';
        }
        field(7; "Contact Email"; Text[30])
        {
            Caption = 'Contact Email';
        }
        field(8; "Contact Phone NO"; Code[20])
        {
            Caption = 'Contact Phone NO';
        }
        field(9; Country; Code[20])
        {
            Caption = 'Country';
            TableRelation = "Country/Region";
            trigger OnValidate()
            begin
                "Country Name" := ApplicationsManagement.GetCountryCode(Country);

            end;
        }
        field(10; County; Text[50])
        {
            Caption = 'County';
            TableRelation = Counties;
            trigger OnValidate() 
            begin
                "County Name" := ApplicationsManagement.GetCountyName(County);

            end;
        }
        field(11; "County Name"; Text[40])
        {
            Caption = 'County Name';
        }
        field(12; City; Text[40])
        {
            Caption = 'City';
        }
        field(13; "Country Name"; Text[200])
        {
            Caption= 'Country Name';
        }

    }
    keys
    {
        key(PK; "Vendor Buffer NO")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        
    end;

    var

    ApplicationsManagement: Codeunit "APPLICATIONS MANAGEMENT";
       Countries: Record "Country/Region";

    procedure GetCountryName()
    begin
        Countries.Reset();
        Countries.SetRange(Code, Country);
        if Countries.FindFirst() then 
        begin
            "Country Name":= Countries.Name;
        end;

    end;

    var
       Counties: Record Counties;
    procedure GetCountyName()
    begin
        Counties.Reset();
        Counties.SetRange(Code, County);
        if Counties.FindFirst() then 
        begin
           "County Name":= Counties."County Name";
        end;
    end;
}
