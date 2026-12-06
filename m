Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549014;
	b=MBTP9E9b7vmiczqCPL5Dr3nip0F34U9hV+GsqOwYSaVngorzm5n3Uk40c/M9dqJRTRDW
	 cD0VhWnIprB1wiiF077+f0OfOLyGTrqyAgEgGHeIACEqMWoyEWn2DNPRZEHjhnh2KzVPh
	 unkbZRq+Mu2oBShg06nS0j3FQQgseiPTwxab8tCOg21ZTpCXojhiGj80GxRKJDqjETOx8
	 tzwbOeje4iVt+Z4hpq03lh8X0QSCCw6sT/XQratPdeacrIP2tDfAsHsT3qJN45w6epbiN
	 TgYUpzKDDj700pVTkQM63mR+8uuRn7UT2JtQj31dywM4H3jIfYLYywTGjezv9R2R9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Unmpmt7wlJWd2L4o7bhjwWJhJvrYRZMFHBHf0UPVSnA=;
	b=uAlL88SUVLMcN69xRzHhVqk76bDvqNdlhRHKhyVJeN66XUxtvRm0jOQ0+GvIdJvJpywL
	 2U+7FKyBjOXqyQUagn/xXiRFwa9EaFRK33rz0q+uwFwGp1czybcgitX73Y3q9fK4JWiV2
	 ldQwPpyPbCkU5FHSO8EYZ5LyjjyxWEf3VOv3D38uyZowhKKg7i7y4icuBpGryFieUH14n
	 R00y1LYQdxuJy3wP3pURK72ibOpJiMdkDGw9bsHC+FdUwaHbCTlgmfs5B4TZrWA8UQtnS
	 P8Zuuf80C/xrsuxAwdmgAM9Mx8jT3uAicP88d99cuZVuwLyDZ7fyCdX8FxVZZ5CpNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="W2O7tSI/";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01522606A33A
	for <linux-sctp@vger.kernel.org>; Sun,  6 Dec 2026 09:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01522606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W2O7tSI/
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3301871a12.2
        for <linux-sctp@vger.kernel.org>; Sun, 06 Dec 2026 01:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549011; x=1797153811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Unmpmt7wlJWd2L4o7bhjwWJhJvrYRZMFHBHf0UPVSnA=;
        b=W2O7tSI/YRdkX5U+iGuoHt6lDyIR+PWAUi4RJguUGpQqdi8+Axaf9q1kJZrxbxnFCg
         KBJ1n6teKjzyow+TRlnPHlayDT3nrRSGnXEsCoGS5v2MBUH92ALSUBIF7vTMyHlO2MBV
         bSM0jlPJ1LtZL0Bf0Usmr2ERjsgonAmARnqrRoJMMQSa/zG5b7Sl2ln1/pcrQEL9HT6R
         0NX4U9oGTtJfOJ6eQkj0yoylHr28PQuJvk8RAMukF+dGRRDMRWY10NECg093795+bzz9
         +JSfWL/ioQ7QwzdnM8UmOGYViJSfMCAKoSu72xW9PY2M9sQqPdoWnnW1BZx45nJtkiJT
         D2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549011; x=1797153811;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Unmpmt7wlJWd2L4o7bhjwWJhJvrYRZMFHBHf0UPVSnA=;
        b=Fpe9hjnYpPQ3kRGjL3TXew0lmpK1KWjdEQlAl4pvU7kZep/1fU9o7fw1GiQuJrvOSS
         6babjyPWNUX6GL3b0upfGNCa+DYg2OqoztyvVr1tmgBBhKhnTee/L85c5aq/6byuHh+A
         ZevkILsM+AgxM4Ljn5peIzTe9h46XWmxZ2uD5+f3a8svwSvLrQGm5nL7Awa7B3dhL6Ym
         ZMwG2Byj5Fco8aSa1r1oPYncJc9NuklRTN0AP0w0aDreKFXD/VF1hVYzMd0gvDEI7R6G
         nmR5M/z5ZiUh/6NrSnFQ0ZRPrGr0qMNPpM1ZTniVnRNTMCrBFx+OrbBylwxZyWGUA0pd
         DYAA==
X-Forwarded-Encrypted: i=1; AL+hErHLzGRGoyBFeShVF6TDBfwrd0nGN3mdZxj5XOI5qH+WjGYKYClpWKDHQtI5f8sS0EtMRyQcdsOMvCl5@vger.kernel.org
X-Gm-Message-State: AB4q+uFAg00oQtnqTeV7hjGS+lZrXiWTZanpl5RrLvvrwQu+76PnyCWd
	vbMz3BH4EiglJUY8jN8IQ+NGq0USB2Tc6+Cx4wA7PLbuz7RxK9OexfSbqCy393HOCA==
X-Gm-Gg: AZFdTZfjP7+zGfZ05rGevgDBOYcgtmyJcdOiKFzlouBK/o02KDN2y5CAPfyIyCtc3A+
	biLxe2UJVuDVZd4/PCk3RZqMeq5S6TE+y+oFOSksoSvXGDLKXR3Ykw6+/y2r7QOyb6Rvbe+8ozj
	r1e8C7ekt0ZLtlFp9EmpQCi8uwWQds/JkghMfR8COv+mybz0Folo9hAzva+e8x1Ghn11mmYnwPk
	24XTpZ2CD5shERpYeCRADv7YysA5ih0k8mwFoX4Mozx1NZv6ZaZ8BJbRa/zrVf0JGMwYRThYUu9
	sABc8MlseqrNfutr7NRSkR6i+5zTNLN4l7s0i1NmbgWkHS3EPtxk17+RAS6azkklg7IxAWcM1fi
	bZaHLDbbRgEcsenvHRnyUsUp+gWwBHnd+lm9U3+q8NokJlaTZ0j08+UZjIe6GKBNguLMBEPXkxk
	KzMQmeDYVN4DS1ibfvwA6RGSyDq3eFCMCvJ/7aUt9l8JrfvgmyAWAMiNUzRK3HtJF7myDbtLyC0
	vF0124Gmywty72qCrkLAd8W4cD6T0ds6GRPuQMhmgFwhr6wtGivSvGF6DzqHEKmZAz5tE6IZF1g
	qFWQYN6uvLL+Xbp9QoXtA0BSOflqXCDYp/afnxOr0MjoKCejqurjHb2gksveRXv3GusOweH2JRk
	odUS77QTTiOMyi3WYRzhQ01J5h9CsAjgBP1qacmX0g1RpE+pcvqsNyjfNqA4hMVvhIMV75FKvme
	Xt5D+bLd3rhQxRp6TZK+tjElTa+38KihT1mdrC+XiChgDBwD14uaSmZaTkgklhgO8ANZ4ZF7mgI
	ZtHaPddMqSjS22U4njhQM9qgSGJi29RtU0VrayF2YL5qPdbxRteXue++NbQaCSrYgn9Yx0pplv/
	LENx0MG7xA8mytQL9UWJGVXubnnT9iCpFF921F0wQ8w=
X-Received: by 2002:a05:6402:5106:b0:6ba:39f2:9e43 with SMTP id 4fb4d7f45d1cf-6bcc1c156a2mr4770227a12.28.1796549011238;
        Sun, 06 Dec 2026 01:23:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc0070absm2346583a12.30.2026.12.06.01.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:29 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sdf.kernel@gmail.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	dahern@nvidia.com,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net v2 0/3] net: gso: segment length of encapsulated GSO packets
Date: Sun,  6 Dec 2026 10:23:24 +0100
Message-ID: <cover.1796548830.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

skb_gso_transport_seglen() returns the length of one segment of a GSO
packet, which the MTU checks of IPv4 and IPv6 forwarding and output
compare with the MTU. For an encapsulated packet it counts from the
inner transport header and adds the inner L4 header: fraglist GRO
leaves the inner transport header unset for the inner flow of a tunnel,
and the inner UDP and SCTP headers are not counted.

Patch 1 sets the inner transport header in the fraglist completion of
TCP and UDP GRO, IPv4 and IPv6.
Patch 2 counts the inner UDP header of encapsulated UDP GSO packets.
Patch 3 counts the SCTP header of encapsulated SCTP GSO packets.

Patch 1 is hit by tunnel traffic from the network (VXLAN, FOU/GUE, GRE,
IPIP, SIT) forwarded by a host whose ingress has rx-gro-list on: the
forwarded aggregates are dropped or their segments checked against the
MTU with a wrong length. Patches 2 and 3 are hit by UDP GSO packets in
a UDP tunnel and by SCTP over UDP, forwarded or sent over a smaller
MTU: segments of up to 8 or 12 bytes over the MTU leave whole and are
lost further on.

The bugs were found by Sashiko reviews of earlier versions of "ipmr:
forward GSO multicast packets".

Tested in QEMU (KVM) with network namespaces, on net (6902a2bb708c),
2 runs per case on net and with this series:
- VXLAN with an inner UDP or TCP flow over IPv4 or IPv6, outer UDP
  checksum zero or set, rx-gro-list on the router, forwarded unicast
  over a 1400-byte route, 1000 packets per case: net delivers 33 to 186
  per case (12 cases); with this series all 1000 arrive with valid
  outer and inner checksums, also with checksum offload on the egress.
- An SCTP association over UDP with a 1500-byte path MTU through a
  router whose egress MTU is 1496 bytes: on net the router hands the
  egress 17 to 20 (IPv4) and 28 (IPv6) GSO packets with segments of up
  to 1500 bytes; with this series none.
- ip6gre_{flat,hier}{,_key,_keys}.sh: every test passes on net and
  with this series.

Changes in v2:
- Resend as asked by Stanislav Fomichev; rebased on net 6902a2bb708c,
  no code change. The ip6gre failures NIPA reported on v1 came from
  another patch in the same NIPA branch.
- Cover letter: test results on the new base; trigger and impact
  as prose.
- v1: https://lore.kernel.org/netdev/cover.1795884313.git.julius@bairaktaris.de/

Changes in v1, since "ipmr: forward GSO multicast packets" v6, whose
patches 1 and 3 are patches 1 and 2 here:
- Split out of the ipmr series (Willem de Bruijn).
- Patch 3 (new): count the SCTP header in the encapsulated branch of
  skb_gso_transport_seglen() (Sashiko on v6 patch 3).
- Patches 1 and 2: name the IPv6 users of the segment length in the
  commit message.
- ipmr v6: https://lore.kernel.org/netdev/cover.1795295554.git.julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  net: gro: set the inner transport header of encapsulated fraglist
    packets
  net: gso: count the inner UDP header of encapsulated UDP GSO packets
  net: gso: count the SCTP header of encapsulated SCTP GSO packets

 net/core/gso.c           | 4 ++++
 net/ipv4/tcp_offload.c   | 3 +++
 net/ipv4/udp_offload.c   | 3 +++
 net/ipv6/tcpv6_offload.c | 3 +++
 net/ipv6/udp_offload.c   | 3 +++
 5 files changed, 16 insertions(+)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

