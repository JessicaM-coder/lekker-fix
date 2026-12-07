# ---------- build that packages my API into an image ----------
FROM mcr.microsoft.com/dotnet/sdk:11.0 AS build
ARG API_PROJECT=LekkerFix.Api/LekkerFix.Api.csproj
WORKDIR /src

# Restore first so this layer is cached until the project file changes
COPY LekkerFix.Api/LekkerFix.Api.csproj LekkerFix.Api/
RUN dotnet restore "$API_PROJECT"

COPY . .
RUN dotnet publish "$API_PROJECT" --configuration Release --no-restore --output /app/publish /p:UseAppHost=false

# ---------- runtime ----------
FROM mcr.microsoft.com/dotnet/aspnet:11.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .

# The aspnet image listens on 8080 and runs as the non-root "app" user by default
EXPOSE 8080
USER app
ENTRYPOINT ["dotnet", "LekkerFix.Api.dll"]
