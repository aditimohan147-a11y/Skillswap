dotnet new sln -n SkillSwap
dotnet new mvc -n SkillSwap.Web
dotnet new classlib -n SkillSwap.Models
dotnet new classlib -n SkillSwap.DataAccess
dotnet new classlib -n SkillSwap.Services

dotnet sln add SkillSwap.Web/SkillSwap.Web.csproj
dotnet sln add SkillSwap.Models/SkillSwap.Models.csproj
dotnet sln add SkillSwap.DataAccess/SkillSwap.DataAccess.csproj
dotnet sln add SkillSwap.Services/SkillSwap.Services.csproj

dotnet add SkillSwap.DataAccess/SkillSwap.DataAccess.csproj reference SkillSwap.Models/SkillSwap.Models.csproj
dotnet add SkillSwap.Services/SkillSwap.Services.csproj reference SkillSwap.DataAccess/SkillSwap.DataAccess.csproj
dotnet add SkillSwap.Services/SkillSwap.Services.csproj reference SkillSwap.Models/SkillSwap.Models.csproj
dotnet add SkillSwap.Web/SkillSwap.Web.csproj reference SkillSwap.Services/SkillSwap.Services.csproj
dotnet add SkillSwap.Web/SkillSwap.Web.csproj reference SkillSwap.Models/SkillSwap.Models.csproj
dotnet add SkillSwap.Web/SkillSwap.Web.csproj reference SkillSwap.DataAccess/SkillSwap.DataAccess.csproj

dotnet add SkillSwap.DataAccess/SkillSwap.DataAccess.csproj package Microsoft.EntityFrameworkCore.SqlServer
dotnet add SkillSwap.DataAccess/SkillSwap.DataAccess.csproj package Microsoft.EntityFrameworkCore.Tools
dotnet add SkillSwap.DataAccess/SkillSwap.DataAccess.csproj package Microsoft.AspNetCore.Identity.EntityFrameworkCore

dotnet add SkillSwap.Web/SkillSwap.Web.csproj package Microsoft.EntityFrameworkCore.Design
dotnet add SkillSwap.Web/SkillSwap.Web.csproj package Microsoft.AspNetCore.Identity.UI
