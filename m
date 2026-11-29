Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795919533;
	b=Ex4TdIwbJ6Z8aCA5CvKU/BF0eiqCioTTzAQAr3FwwAgreNwZdquVT3Tuo4Q5Xj5tiIBe
	 NAn83vyKpLQdvJY7baMVKXSwq+vCTyE+XOI3W+uO/VNHMXNDKKGkoKWFYAJ0E4LFi25Ys
	 W8Gf9OtsDokGEyu5Mu7Q538+/0XF20ZRk1uc/vBigfrJDIT5cb5Fl8iiw2m2O1tRo6FTt
	 OcX8z3ydQvarcTuAFDsp/kKkW1FPyV/l6nHNhfeCJQcLagZ2A+hmAXxXQub/lqWq06gbL
	 yvmcYbya/8yRypNZL+2YInLO3AeUjwP+pyfitH3Turm6WX53nQYVtgYxxiWcjn3/r7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795919533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=06Xc0ddvGHZawIK4l20RiPzecPgpH/e/8isQcIvJpnA=;
	b=4DaKRFbD8fgTLxJa/5w6OKbLk4fienD/SYKgzTLq7OphWpYr1GyEy5GXoHGsnEEkIOBn
	 R0ZVjAUZr98bD4WkgC8mtFqXkzxtWYM1WIT4+yRTdZHhi/fVlHlx+jf3FtofdFXCGfOEu
	 8lvfpmvE6UmR5AznxoJzn+g4Rgs+wkrNLXARYKhoWCiZgQKTdfRHtlvyQvAY/Vgi62lGl
	 Wi2wzXkj/B40WvUYAZ2trG3l5CEk2BIL6ulfNc7HpaBHI+T6pWvQNPE+KC8ss123+pRNP
	 mwwyVQ62QpazY2vKN7+IOrTj3WgCIXABh7anlRI56U4icEslKAwSV7uu+OPwWI+H+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2AMXOSn;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23081606A31C
	for <linux-sctp@vger.kernel.org>; Sun, 29 Nov 2026 02:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23081606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2AMXOSn
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so1847121eec.0
        for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 18:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795919532; x=1796524332; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=06Xc0ddvGHZawIK4l20RiPzecPgpH/e/8isQcIvJpnA=;
        b=E2AMXOSnavtkHdu3iGWSsTzxAgfeZdJnrNY07O133Wtty39SFZHaXPPJuCIqGaZLre
         jew00hoY2NKkLMFwOFBXsv7u68APJJE7oK8ydo+6sP8Y63SElq8xSKa5/HpeZ9DU4zxu
         ZXCoRYQATCceIt1YrliN7XQoRzfOpCL4PTFepw8oDThOXw04qHdMs+Jvxydg+8IP+FJ5
         ceT3y20orUywvxWSO8EFPluvpGohW+h4p+MR3IkMGZdjgbaZa1ROXZbbB4gYIB3EKHX3
         ylfnGTtPBMoMjrGSQ9604VQpG6l712xJ1zhESF9465KmO+CrUiOs2rxJZYKbtmIsFlPm
         M7dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795919532; x=1796524332;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06Xc0ddvGHZawIK4l20RiPzecPgpH/e/8isQcIvJpnA=;
        b=bF4SoH+zHggn25hLdA98fsGDT3dsx494O/PgfF1uLTx4wENn0hLpzahPIk+ptgngxv
         rsyuhbUP6oYJquTR91roGuZKhp74WTQFcfxB1q8b/yyFLW2JIrGZqZJ8O+qciwhjNpAB
         yHWMYwr0BK66euFeo6jXx90Q39Z/4SFQqbrcAq1/BtL5HNlcXfT6dF6qC81skBaIED2b
         jZBycH+dq9cFFEFyN0vSCNzlAuK7VWAnr61sQSDmwC/y1m9vAl8KYANXFG1mj0n+XOVu
         S9XaybWhexyW23oLOKvUWb28bQmPUih16ypJczk2ND8gKrJEHiw+Ca0WFvezYDgA70mt
         RR9Q==
X-Forwarded-Encrypted: i=1; AL+hErHzMBMlEzAAJXgMqhoITKfhPJBzsGpOESLiqo+Wt9rM+lww6WrRgpo/LQP55PehYKQPhs5a01oLun3f@vger.kernel.org
X-Gm-Message-State: APuU4Z9+9pXV+5ecuVG7Eh0UHyBmQaVUwybonZAwdQ2tJK00w7AmOr7x
	9JYHQ0Us12IxxYmQ3+HqOj3ug4F87xTJJjWO3gUxBqus9fi4C3l/7C+x
X-Gm-Gg: AZFdTZfDsRyiXUUuoaYIONBbstgelXrh18ujCR70DKYE+wZCO9fdeS1sjhsTHIY7SZd
	fhoVOfh8EEv2fojzAmNWnxoZyr8zAHVcEv/vYVFx9pBnE62mJ/Gl5TuYwwMRxYdFzPWvF7it+84
	cCTRW30xJjDEjRUEN4iroS/Xd5PUFlanz1F17IZe0PAHgij4f5IrAtIJlQOjkak2grXzfleFknS
	ZSy6kW5ccR7XS6KY2FdG+dAx2/Z634mnwY4l8SQvwxaZs5VL7UZpLO2yNCI2f64joY7RPoh6DPu
	PJyD5tzVPGnGnf37d/qukDRuGg/9clF5QASDD56AQ4gC+15aSThMlMombUdU3WGq0mEG+YRD461
	6NCpqcdE9TXqw7+pqr956ssSLz38K6VgAQH6tQt0RZflwNcUBVQMIVj3TcWRPVN2KlhUwZq/AYC
	Ky+cSkd4EbaezT4ab1Jo0QceQVQIzDzi+FY9tJ54Z3UBucUAbiKQb46LdC+d0qNeiDtmu0UTHlu
	RtIfdeEIEWwtztEk17Sezt7bCAjUMrLJL9ZJMKLZPC0PgT3ao0Eq/P01ijye5gK4mWT0m7CcxOH
	tG9ztFTN612vkk4KjhUwPyw=
X-Received: by 2002:a05:701b:4659:b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b57cd0bb75mr15200878c88.23.1795919531795;
        Sat, 28 Nov 2026 18:32:11 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm81884275c88.5.2026.11.28.18.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:32:11 -0800 (PST)
Date: Sat, 28 Nov 2026 18:32:07 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, ncardwell@google.com, kuniyu@google.com, 
	alice.kernel@fastmail.im, wang.zhan@smartx.com, marcelo.leitner@gmail.com, 
	lucien.xin@gmail.com, linux-sctp@vger.kernel.org, dsahern@kernel.org, 
	steffen.klassert@secunet.com, nbd@nbd.name
Subject: Re: [PATCH net 0/3] net: gso: segment length of encapsulated GSO
 packets
Message-ID: <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
References: <cover.1795884313.git.julius@bairaktaris.de>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <cover.1795884313.git.julius@bairaktaris.de>

On 11/28, Julius Bairaktaris wrote:
> skb_gso_transport_seglen() returns the length of one segment of a GSO
> packet, which the MTU checks of IPv4 and IPv6 forwarding and output
> compare with the MTU. For an encapsulated packet it counts from the
> inner transport header and adds the inner L4 header: fraglist GRO
> leaves the inner transport header unset for the inner flow of a tunnel,
> and the inner UDP and SCTP headers are not counted.
> 
> Patch 1 sets the inner transport header in the fraglist completion of
> TCP and UDP GRO, IPv4 and IPv6.
> Patch 2 counts the inner UDP header of encapsulated UDP GSO packets.
> Patch 3 counts the SCTP header of encapsulated SCTP GSO packets.
> 
> Per issue:
> - Trigger: patch 1, tunnel traffic from the network (VXLAN, FOU/GUE,
>   GRE, IPIP, SIT) forwarded by a host whose ingress has rx-gro-list on;
>   patch 2, UDP GSO packets in a UDP tunnel (UDP GRO behind a tunnel
>   socket, UDP_SEGMENT over VXLAN) forwarded or sent over a smaller MTU;
>   patch 3, SCTP over UDP (net.sctp.udp_port and encap_port set)
>   forwarded over a smaller MTU.
> - Impact: patch 1, the forwarded aggregates are dropped or their
>   segments checked against the MTU with a wrong length; patches 2 and
>   3, segments of up to 8 or 12 bytes over the MTU leave whole and are
>   lost further on. No memory safety issue. CVSS 3.1: 3.7
>   (AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L).
> - Until the fix lands: patch 1, ethtool -K <ingress> rx-gro-list off;
>   patches 2 and 3, nothing short of the fix.
> - Found: by Sashiko reviews of earlier versions of "ipmr: forward GSO
>   multicast packets".
> 
> Tested in QEMU (KVM) with network namespaces, on net (28a371228d4e):
> - VXLAN with an inner UDP or TCP flow over IPv4 or IPv6, outer UDP
>   checksum zero or set, rx-gro-list on the router, forwarded unicast
>   over a 1400-byte route, 1000 packets per case: net delivers 35 to 195
>   per case (2 runs of 12 cases); with this series all 1000 arrive with
>   valid outer and inner checksums, also with checksum offload on the
>   egress (5 runs, one with KASAN).
> - An SCTP association over UDP with a 1500-byte path MTU through a
>   router whose egress MTU is 1496 bytes: on net the router hands the
>   egress 20 (IPv4) and 28 (IPv6) GSO packets with segments of up to 1500
>   bytes (2 runs); with this series none (5 runs, one with KASAN).
> 
> Changes since "ipmr: forward GSO multicast packets" v6, whose patches 1
> and 3 are patches 1 and 2 here:
> - Split out of the ipmr series (Willem de Bruijn).
> - Patch 3 (new): count the SCTP header in the encapsulated branch of
>   skb_gso_transport_seglen() (Sashiko on v6 patch 3).
> - Patches 1 and 2: name the IPv6 users of the segment length in the
>   commit message.
> - Rebase onto net.
> - ipmr v6: https://lore.kernel.org/netdev/cover.1795295554.git.julius@bairaktaris.de/
> 
> I used Claude (Anthropic) to help write these patches.
> 
> Julius Bairaktaris (3):
>   net: gro: set the inner transport header of encapsulated fraglist
>     packets
>   net: gso: count the inner UDP header of encapsulated UDP GSO packets
>   net: gso: count the SCTP header of encapsulated SCTP GSO packets
> 

This seems to be making gre tests unhappy? Can you check?

https://netdev.bots.linux.dev/branch_deltas/net-next-2026-11-28--18-00.html

Or is it the ipmr series? Dropping from the PW for now..

---
pw-bot: cr
