# Сеть: интернет, DNS, zapret, VPN.
{ lib, ... }:

lib.mkMerge [
  # NetworkManager.
  {
    networking.networkmanager.enable = true;
  }

  # DNS через Cloudflare; systemd-resolved запрашивает серверы с шифрованием DNS-over-TLS.
  {
    networking.nameservers = [ "1.1.1.1" "1.0.0.1" ];

    services.resolved = {
      enable = true;
      dnsovertls = "true";
    };
  }

  # zapret (сейчас выключен). Параметры и белый список оставлены для ручного включения при необходимости.
  {
    services.zapret = {
      enable = false;
      params = [
        "--filter-udp=50000-50100"
        "--dpi-desync=fake"
        "--dpi-desync-any-protocol"
        "--dpi-desync-repeats=6"
        "--new"
        "--filter-tcp=443"
        "--dpi-desync=fakedsplit"
        "--dpi-desync-fooling=ts"
        "--dpi-desync-split-pos=1"
      ];
      httpSupport = true;
      udpSupport = true;
      udpPorts = [ "50000:50100" ];
      configureFirewall = true;
      whitelist = [
        "youtube.com" "googlevideo.com" "ytimg.com" "ggpht.com" "youtu.be"
        "discord.com" "discordapp.com" "discord.gg" "discordapp.net"
        "instagram.com" "cdninstagram.com" "fbcdn.net"
        "rutracker.org"
      ];
    };
  }

  # zapret2 (сейчас выключен): отдельные профили для TLS, Discord Voice и Discord Media.
  {
    services.zapret2 = {
      enable = false;

      firewall = {
        # Профили применяются только к проводному интерфейсу этого компьютера.
        interfaces = [ "enp2s0" ];
        tcpPorts = [ 443 2053 2083 2087 2096 8443 ];
        udpPorts = null;
      };

      # Общий профиль для перечисленных TLS-доменов; priority задаёт порядок относительно других профилей.
      profiles.generalTLS = {
        priority = 50;
        hosts.include = [
          "^dns.google"
          "^dns.quad9.net"
          "^dns.nextdns.io"
          "^doh.opendns.com"
          "^doh.cleanbrowsing.org"
          "^freedns.controld.com"
          "^wikimedia-dns.org"
          "cloudflare-ech.com"
          "encryptedsni.com"
          "cloudflareaccess.com"
          "cloudflareapps.com"
          "cloudflarebolt.com"
          "cloudflareclient.com"
          "cloudflareinsights.com"
          "cloudflareok.com"
          "cloudflarepartners.com"
          "cloudflareportal.com"
          "cloudflarepreview.com"
          "cloudflareresolve.com"
          "cloudflaressl.com"
          "cloudflarestatus.com"
          "cloudflarestorage.com"
          "cloudflarestream.com"
          "cloudflaretest.com"
          "cloudfront.net"
          "dis.gd"
          "discord-attachments-uploads-prd.storage.googleapis.com"
          "discord.app"
          "discord.co"
          "discord.com"
          "discord.design"
          "discord.dev"
          "discord.gift"
          "discord.gifts"
          "discord.gg"
          "discord.media"
          "discord.new"
          "discord.store"
          "discord.status"
          "discord-activities.com"
          "discordactivities.com"
          "discordapp.com"
          "discordapp.net"
          "discordcdn.com"
          "discordmerch.com"
          "discordpartygames.com"
          "discordsays.com"
          "discordsez.com"
          "discordstatus.com"
          "zendesk.com"
          "frankerfacez.com"
          "ffzap.com"
          "betterttv.net"
          "7tv.app"
          "7tv.io"
          "localizeapi.com"
          "klipy.com"
          "live-video.net"
          "youtube.com"
          "googlevideo.com"
          "youtu.be"
          "ytimg.com"
          "ggpht.com"
        ];
        parameters = [
          "--filter-tcp=443"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=0x00000000:ip_autottl=-4,3-20:repeats=1"
          "--lua-desync=multisplit:pos=1,midsld"
        ];
      };

      # UDP/STUN-трафик голосовых соединений Discord.
      profiles.discordVoice = {
        priority = 75;
        parameters = [
          "--filter-udp=*"
          "--payload=stun,discord_ip_discovery"
          "--lua-desync=fake:blob=0x00000000000000000000000000000000:repeats=2"
        ];
      };

      # Основные домены Discord по стандартному HTTPS-порту.
      profiles.discordTLS = {
        priority = 25;
        hosts.include = [
          "discord.com"
          "discordapp.com"
          "discordapp.net"
          "discord.gg"
        ];
        parameters = [
          "--filter-tcp=443"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=fake_default_tls:tls_mod=rnd,dupsid,sni=google.com:tcp_ts=-600000:ip_id=zero:repeats=5"
          "--lua-desync=fakedsplit:pos=1,sld+1,midsld+1:tcp_ts=-600000:nofake4:ip_id=zero:repeats=5"
        ];
      };

      # Discord Media на дополнительных TLS-портах из firewall выше.
      profiles.discordMedia = {
        priority = 100;
        hosts.include = [ "discord.media" ];
        parameters = [
          "--filter-tcp=2053,2083,2087,2096,8443"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=fake_default_tls:tls_mod=rnd,dupsid,sni=google.com:tcp_ts=-600000:ip_id=zero:repeats=5"
          "--lua-desync=fakedsplit:pos=1,sld+1,midsld+1:tcp_ts=-600000:nofake4:ip_id=zero:repeats=5"
        ];
      };
    };
  }

  # AmneziaVPN.
  {
    programs.amnezia-vpn.enable = true;
  }
]
