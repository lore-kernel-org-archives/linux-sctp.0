Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951763;
	b=YSOm52LTt1HwFeH17AteHB6nb/8o7GURNhgMuyoCg2WIcaHMCZK09iTQUNv8woNC+81R
	 2WSGaZ8p+UaR+7rbW3VXPkkng+dNeLcYSrVaDYVWcjM5GMNn/3TRWkOzmz1R6uDBd7LZt
	 ZhqrG+lvSoyWgESP9b2tKvOueIViJdIOg+PEeg6vKVMcq6mO9ciqI9Wbo9paf1KCj/zPE
	 QNIrmtw5fuO13vKSycdgGKvyGkK6NwAD9JO1qTsrtv6ow/kwK0Hmaaa5j0AXgnrGqnn6t
	 FyZ2spk0zK4Yx7Nna/oy+vPJ/bhYUV1oSRJ4nhuzaKtJddQO+u6J5ZI575i5FkE2l9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OfYfIaKo6YBkbYTsQRt2aKuSDWSvvHn7ozNMU2bkwJ8=;
	b=jXrfRQ6thpAHHcYAF8uQPsAsPeo86vGA1YCWBArcrZSUIxnryjabNzENVfqsKjXZ7ip9
	 gB1ZHFpG1/xe3r8o2bRY4HQ8+Nc2bJIYzA3H0Rc9fARl2XNTKpn0GZwaapzeAYi8PxDbQ
	 tm2v21QHHe8zM245as1n9M9wHzns1p/EAYrGz8qC9o6DLSFCk2LJ5b8Thpue6DCdooHnA
	 VFC6IeeexNwpb95hIK6wPmO2wfdVC+7cq7laAfEoIFZ80xC8dw/31K64S5qkUyN1X9aPL
	 hwfmELuvv1qfqjz9zCHpoV27PFXmoqKOwkzXpJ+MOtDevTu/pMfqWf2wEt3KrUszTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ORmfVEnj;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E46606A31C
	for <linux-sctp@vger.kernel.org>; Sun, 29 Nov 2026 11:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E46606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ORmfVEnj
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so12252358a12.0
        for <linux-sctp@vger.kernel.org>; Sun, 29 Nov 2026 03:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795951762; x=1796556562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OfYfIaKo6YBkbYTsQRt2aKuSDWSvvHn7ozNMU2bkwJ8=;
        b=ORmfVEnjDPb7TdbFQFplunrh8u2gf+Dmw+mST8ncPjkDK8KPc0KnxEsTfB7TR4KU0c
         onJfK/t5VpM3Q05pa8TRqob9or07uDmZ8+tatw5wEBsfiQ0HB/OR9YgKPMI7y+c7iVY7
         TBp1Ts4lRLIJsaut5PQWadMmxWbpaZqFyxeH/Jn32jVOM/vtl+O7pHroWBwM60D0B/T7
         WNkclG6GNtnL56pMRts0KK9FJSElqgsR14Z5VdmevQiOzMi2LAvuE0xSguow6qLmD9w+
         torEZ/7RvRzzBnSzH7dvCyscg/JYc9p/HXryQcn7RSK74JhwhynefbzU0f3HE/PS2t2J
         Hhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795951762; x=1796556562;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfYfIaKo6YBkbYTsQRt2aKuSDWSvvHn7ozNMU2bkwJ8=;
        b=GzsNQar/0iotDyEbz86AEtp0bgFMOQpU7oPY+Gn5DgRE2x7hQOIRwHFBL/0LnWLYl7
         7JMexe4XJ1oJtScaQ194ECW+G8bOnUcJuCjmb3Rv357uM4qbPiE7ZmeNmpNwloWhS+cz
         2vsLKfk0bK9rHK+AygPtXVA1iQmTwjuRlZXDfw4OpxviVOXX/DN2HgM2wcWITTxEKwMS
         SdNpxVtZri9MFflzAdNpOc99G7Q88bSRrKhu/Q6YXhdsT+E3ND5pcXeu5oatvYHQA3rx
         xvPsizTbBuOhN8ZGsEUhRezxqv4peAJHnlAMtUMKAUETwuyC30tUFKVSvbcbr/DAVq2c
         /Epw==
X-Forwarded-Encrypted: i=1; AL+hErGjIgdYy1odxGtwt4CJB2WYXqHFDfJPnAcRxVo8H+Jp7xLsBSZa/QummhyBIKSKC5rKSmrZeEF284n8@vger.kernel.org
X-Gm-Message-State: APuU4Z8NTDAESzK0Aot/C6o6rHGXZH9AsYkfkyUUI4GbVTWaDCB2ZLEq
	Ud1izBrCe588OPI1trjYCNmBMAD1cQhbuTYPwS7EDnD5vMK9wAF11A3YKF5EbAaBgQ==
X-Gm-Gg: AZFdTZeHGnbIMsdschgu51qzhCVlhYf/EzrOX2psxdl3ihgqiGgwWzEPjwgAK9BE27y
	u6vRli0dsxd1Zs7wmf6I6zyPz16AYdrON41Mj5C+NdKNDHZt5dZziv3xEOJnawQqldp+K1kJ3rl
	Q+6Mq1VKufp6vl6vcfxcpilPIHgsceY9/uQoTp79CW3uLCZKp/TtRyrUHClk9GLeX0gfA2lUmBR
	aP/ETTqchHZQr2fH1ySVXOq9DkoWeohwF5yv5kXA4FnRXybB9iXYZsd2F0JJfxMN/ryQH/Ye/wq
	ZVeJ91tozw5Bhgjp6IcbdWZeCde01L82kKXB3sWq2PchvlVW/00+5al1tKscP3WlkOUTafvYolS
	7XDhnkyrsHr6pduy7m2DgontapF31NRW4JD/U34VVsQzu3V+P2HhN510LaPyODq6ElSS8beGMI8
	ZMLdH4UUp3m4oT65GZxwMLaoNebaoyAeDy1Y78s1TVxk6KbRA++CqTs497GrW8rNIeS01HgZI1r
	w6EgxkJhOk4hoOh0V432nwrGxRGYv2Ty82DusUbWXULiBPByhLE6s3DMq/xz4z4Q1/CsBANOYqQ
	eJX8eEpPPMFdQ4RSpR4jQKPO19XIoeXtPhkjPGi8LixKb82pmo0/GTGMx2/bRHVa173bpmP40Om
	95nALqtziWEcTfEq3Y9miFhuYvpIgDKAPKVdLlCweCTr9XolKAa05cXG9yn5DcN7VoveNNIyCXs
	8uX1Pc5CwJVRMlew5twu8tXQpNJRMXo2qn33qC4yPBGf25mzrOl5anaWZDpOqJ4StfMCyuz/8h5
	LaYjo9I/Ncl0mTJFxpoBG7vyrXIJVEOcq4oltHn2kXxuMxNXV/2x48k+i1w1dQY7WujXApYx3uE
	mkyj99N5O0/1
X-Received: by 2002:a05:6402:2105:b0:6b7:6485:23cf with SMTP id 4fb4d7f45d1cf-6ba37e935femr23384428a12.42.1795951761577;
        Sun, 29 Nov 2026 03:29:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm12926905a12.25.2026.11.29.03.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:29:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: sdf.kernel@gmail.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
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
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: Re: [PATCH net 0/3] net: gso: segment length of encapsulated GSO packets
Date: Sun, 29 Nov 2026 12:29:25 +0100
Message-ID: <20261129112925.1451886-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
References: <cover.1795884313.git.julius@bairaktaris.de> <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/28, Stanislav Fomichev wrote:
> This seems to be making gre tests unhappy? Can you check?

It is "netfilter: ipv6: fix out-of-bounds write in fragment
reassembly", which was in the same branch and left it in the same run.
Its new check in ip6_frag_queue(),
payload_len + sizeof(struct ipv6hdr) > skb->len, runs after
ip6_protocol_deliver_rcu() has pulled the skb to the transport header,
so it is true for every fragment and IPv6 reassembly fails. The case that
fails in the six ip6gre_{flat,hier}* tests is "ping GRE IPv6, packet
size 1800 after MTU change", whose ping is fragmented.

> Or is it the ipmr series? Dropping from the PW for now..

Neither. ipmr v7 stayed in net-next-2026-11-29--03-00, where every
ip6gre test passes. In QEMU on net 28a371228d4e, ip6gre_flat.sh and
ip6gre_hier.sh three times each, the case passes 6/6 with this series
and ipmr v7 (Ip6ReasmFails 0), and fails 6/6 with the netfilter patch
alone (Ip6ReasmOKs 0, Ip6ReasmFails 589).

Could the series go back to patchwork?

Julius
