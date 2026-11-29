Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976771;
	b=DFRKikWk4D0lF/v0dQN9agL5dKpEuMPQbeEHZ4d4kWZ0BZi50b8Awj4BdZpEV6fsxrMF
	 j5Od1ArJ3uelHzRXPY+OS2/tOy43IB/0U1QHkfpU6IO3mUr0GZHUDs3MceBDNCieSP5Qj
	 2af+WkYCuc0p/gMPC8Rt5lFHRAf8asosIiieUar3k0prnwQE92f49afki3Y86+gRLLk14
	 dlmwO023w/QVNDgtdBLFigLWqxIGNinERO4a/kB5zyaQlzUnd96/az4NArmOyM/PAQGw/
	 GyDM0YKvRqAvbyRGJy9ezvvFfKentI6XrSwD5RA7P4DCCeLpIp77fYlvaGGGyBWyU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6GZvB9ICT3elsUmpWfHpHKL/XbTCvDGRZekw17YxgOc=;
	b=fqj4GH80irQGUmmH67Dz1o4njrGbx8hp1X8de40zAESKPgXqH4oDLu3Rutoe/0d1qkAp
	 o8jrWB4mztwtMraoYqG3d4qwMoClFokMeRpvd1JOd3rZo+g/EGVO+jbzLaNMQPDPt8lxD
	 8iyUJjuqJr4+AQEAt1C5R2tzRWS5/VN2K3V/topLNuv47cm2/7a5qfkzrno1+DVjymDIU
	 1ffmnPVn2q017z/NBkZ/5d8b9KvwoDpszgGku0F7SCW4C+Kl/CZBc8wfM3WyjmpRungIB
	 lvifleXVXZhRNgVVD599LTj1wdnrYqnW+dnGH6kfwusC7zwLj2X6sAn/1M9uY7HdWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRfF5QXI;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADABC606A33D
	for <linux-sctp@vger.kernel.org>; Sun, 29 Nov 2026 18:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADABC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRfF5QXI
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b56ef9fef7so226726c88.0
        for <linux-sctp@vger.kernel.org>; Sun, 29 Nov 2026 10:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795976770; x=1796581570; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6GZvB9ICT3elsUmpWfHpHKL/XbTCvDGRZekw17YxgOc=;
        b=cRfF5QXIJmGYvEAuqpRsXvMFv2BrjvYCyVDtitah23id+RftrnOiXPxFyinh2TC7QY
         Q6L1PoJ/IwOUoQyRMkwY0fqtmjC/+JWxpDr+gunJHIcqD+t6awAqNuN726U9hLzvO1Xj
         U6qW6WAIQ2cvovKy6U6FsO466E3ueJmukszgq0jkezjQe4ry3aWrJhiE6dDl4XxLAvTB
         s36y78j/38tsOVszI0PGbg8G9JzS4fGRjnbqzLPAlT0v2eFEyeCiymS0MFA3bhbnys7q
         a4yZB3XAT3yG28wxi3nGxyCBCi9htPXh4Y9dPbRCXD78MFMXPT55kY1PaZz7Zzq8J+Nf
         H4+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795976770; x=1796581570;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GZvB9ICT3elsUmpWfHpHKL/XbTCvDGRZekw17YxgOc=;
        b=z22HdZveoW8iACBj5q+x10tD0WPm7UhzD3wB0ufcO4jzQZcqCSR2hKu4Ei62Uzxgi4
         aUEoCRLmPoquvdvFyjpUNxZBGI91wz6N7hhJg1W1dskIShsSH2wa/FjnwiYI0B/YAv06
         sf4G7ixWCptg8ATVm1trQFmtux+1pEftJGNoIH9oxT7D+EScyXiiOibY2vQZ3t3Asn8z
         pKqbvqkT5OxJtXu04vVGzOmn2vsbQpvNCQFKD2SHJ70t+LmZchbuKcBiZzIw3mAPT8eM
         Yyv5huf7s1JipxD0KYlZ0OU+7wvL1yBOb7pigfEQQcAmf6bANaCt7OF/i8KNlJyj45eS
         tPRw==
X-Forwarded-Encrypted: i=1; AL+hErE4KKU3SK+qC6LyTHHliXila29a7HNf81bfiHeR6a4SMIgbBUr/vlYl1F64nftT/o6GmQAzX5fES8c8@vger.kernel.org
X-Gm-Message-State: APuU4Z+SOZd7xGbHjcCV3jMOoewFfz9FgG6N/fUTLlOzXTFnJ0vU3OuI
	vgk1BLBLmNGDd4eTv5wQ1EhF+hhQ+UD0JR9MQSXTtBRONCEpXvdPMoLO
X-Gm-Gg: AZFdTZeN8OQ8BmAzd9D6SaTIZTgrDAcBdt5VVBWOyOEyh7Sx4AHpy5Xof1P1J8BM2MZ
	ZS6ae7/eWob5BC2L9HKvc7Bi8LgGTh6AZXNtYM2N+9piV+TD1MoMximgyLCMJ8QIAm4R89OIE3E
	HqnekwjYdERKQFHyxX7WrTIn8Mw/CZ+S1I3lkMDC8GLfLhPSPTMWkdgoPYbV/tGp0G3jtmfHwoT
	41n+f0fa8z0VqnIhfg8fGmIKvVbPUie2Vi7eHMJStjaj58FEnNWb4a8DiCFP6SVo/CdlnYJI0oh
	GWNBuDxfUvOPuSD4hGQJEk1vOombaBHaPFsrIiE4U0sF3h2QlK+U9gzsBx3I+i6OpQl71YsLGPj
	QLD+TFDdLta43VEnrZjndshNkrGoe0WGH6DRQDGJ/0VBKfEjaA/AXwp8sQJRSDvYXhtn4bHPxZ3
	RSmpqv4ofocGlsyeSfJmmwkWrifYI0jb2dPGk2uC2s+q/6Wm48nJ6WZ161RJew3KY68F5HOk/r5
	qKknAON/SikDp2mMJL3tu+wppV3I/eu+b8WJpXEsVvhPSzSPm7BXeW9CmJR7n4NlazQ2tvxH4Xj
	2hs4qauY8dZT5KbWsQFXc1Q=
X-Received: by 2002:a05:701b:4551:20b0:1a9:4d51:8c33 with SMTP id a92af1059eb24-1b5569167b4mr28193236c88.18.1795976769769;
        Sun, 29 Nov 2026 10:26:09 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:69::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm65845225c88.4.2026.11.29.10.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:26:09 -0800 (PST)
Date: Sun, 29 Nov 2026 10:25:37 -0800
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
Message-ID: <awxt7Y-N-qnXUfIS@devvm16445.scu0.facebook.com>
References: <cover.1795884313.git.julius@bairaktaris.de>
 <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
 <20261129112925.1451886-1-julius@bairaktaris.de>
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
In-Reply-To: <20261129112925.1451886-1-julius@bairaktaris.de>

On 11/29, Julius Bairaktaris wrote:
> On 11/28, Stanislav Fomichev wrote:
> > This seems to be making gre tests unhappy? Can you check?
> 
> It is "netfilter: ipv6: fix out-of-bounds write in fragment
> reassembly", which was in the same branch and left it in the same run.
> Its new check in ip6_frag_queue(),
> payload_len + sizeof(struct ipv6hdr) > skb->len, runs after
> ip6_protocol_deliver_rcu() has pulled the skb to the transport header,
> so it is true for every fragment and IPv6 reassembly fails. The case that
> fails in the six ip6gre_{flat,hier}* tests is "ping GRE IPv6, packet
> size 1800 after MTU change", whose ping is fragmented.
> 
> > Or is it the ipmr series? Dropping from the PW for now..
> 
> Neither. ipmr v7 stayed in net-next-2026-11-29--03-00, where every
> ip6gre test passes. In QEMU on net 28a371228d4e, ip6gre_flat.sh and
> ip6gre_hier.sh three times each, the case passes 6/6 with this series
> and ipmr v7 (Ip6ReasmFails 0), and fails 6/6 with the netfilter patch
> alone (Ip6ReasmOKs 0, Ip6ReasmFails 589).
> 
> Could the series go back to patchwork?

Ah, sorry, you'll have to repost as a v2.
