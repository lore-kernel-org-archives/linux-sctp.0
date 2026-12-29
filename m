Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586906;
	b=326YvtubTD23J2KHJ37MtfDYv02R6kLcjgjHQqkVYUriRFE9YsGsYBhLA+b4KgWubCPD
	 57Q6+vBw7kTTeJJhA27wug7AksCw2an+Z/lWopddZb0SWROvKbiQ0VsGIpbSffER6WnL1
	 oXRQMiKN/ywVOYpdx98HLDo0Gf2BuytLL4TidfGHtgHubOPIBvPfYJYnghj6i0XIqpXMg
	 58q2A2EORfe5mnuuhUEcN+a5/fTfLsv5n9RBoZtTJ4MGciyb0G57pW9wtQck8RXi+CNnU
	 gkC/8IcMAKAtbbhx9jbgCSLtNF6DW1pVZCsEcreN9azFk/xyFNZx9O3b4R/YqBt4g3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
	b=SOkPHbEnnkvSQ+3YjGFQaLuqKCq22ns+jNGPTXcuLf1tAUmCPcxobsEg/I2g82QR04CY
	 8cQq6iqaFKXoM5tVJtG0KPJ8QM4WS00esQvS/77uV7+w+Du7d92fFyOG2QoA/oNY12gy4
	 G5dLA6rvWF1TEE4NuucoSF8zbuplMxNpW77IDqh15R/MunkHWtid2QNK0DDRzdtUzIYbA
	 /CnTxmDYoIA+priL23DNC1pO4SOrBGvSOqO+KUfPpf7DdSbn3K7ySgCrBtyPjR9ihsOGK
	 lIddlzXH1FW/BkLBVJLnKHW9FCO/s5LP8SzD20qaAg3xxsecUynh4PqSEx4ngHHjsYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQWfoZvq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF24D606A31F
	for <linux-sctp@vger.kernel.org>; Tue, 29 Dec 2026 23:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF24D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQWfoZvq
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so2866334b3a.1
        for <linux-sctp@vger.kernel.org>; Tue, 29 Dec 2026 15:28:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798586905; cv=none;
        d=google.com; s=arc-20260327;
        b=OsJ1DmSlpEpnAPXioK2DDotlNAHcTrWNlrbZu7UMR8d6ZSc2p1gdj06zLNCo6aVZhf
         V1cohLRTPU0oauJaALlS7ZcR0NicCkrsInrizr3BPEfgCnQtf1C9O4rpNQWGcxnwmgYb
         Md2+L124IZMz9vEUW39RF9Ol3QbbXQlBUeVpc/SNN9Ifi+YivNnQm0K8hFYT3tRPoYod
         F8Dw/3IIDnUTQrCoftTdC5sILmmsletaqCOHt73Ne07ktmkoN2kt6f1Zx658rXhGw2Od
         aU9EB0E13swwgKkjEWWGofLrlpZ1b3+k/yVgLxzi+kb7uRQMaWuu/UmnuWQeUXEFOGEc
         EtLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
        fh=VsF6BnxUkihNsBKL9jCwGnVWFbvhehMcg/qDd48y64Y=;
        b=R8Xokf1UBbMy84sTZu6djHEGGI9EuBwRLlmdahBruPiWPmMBUrtF+Oysq4/zKYGKRw
         qxybsnM8jNBWyXHwpBtHCNI/cTmvkLptXgEy6WnqS2DQNEvlTbsRCe/eYNcmw9i+SkM4
         0A1/bxTzPO4CmszY3G7VHHjrSzlXRziA6Ecp/djAHlmJ99TteejE3QNW9R4Td/jBBjDN
         170liaFrvTI41pZDkfk2AVWq6vwBuoxIbOopN0KO0GrsKQDCvnBLY/xhhu8++X+Glh9K
         4eqw9FUrJDuwgpkI2sQXigIfXbRopwC0lazp+0yl+S6yoJTSIsos58n90aHmOC0ZQ93I
         j2nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586905; x=1799191705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
        b=kQWfoZvqapjec2wS58us2rjMXx6eDAu8akprQfT+bTd1YTOrR138QzFyUnWkjakszP
         nNjLUbJiRYNe93sxU0zfnxfGulp6dDxCIwQnL49OgAZfuKZrfIYMF+UtVZ3r6zpx0H3S
         YVavG2VYyjIVoNvZF9N/G2tGjzXo/5RIAEZI+31qpHvQKvDb8HMJgv8iBlnn1/pg9CC7
         w/wPw1S+hzkvT0lJfNjRxy27rZDuvooXW3ck9hZKjRtqc8Ax0zbooYfP9B6h0v2ck6tf
         7kB8StIJZDAHsHrBKpInvrGzH3TpXfpewnmYMUnCgXoj/GGIpnRTRJsmzwwYxhZXrBJC
         w4cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586905; x=1799191705;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
        b=MA9GHkk0n0X6uUZafxqXeFsiRpiWgQSmexbLqq0rSLtXHjB0nIRqN+nbTcMKbCwuHF
         3qvA/Yn0dD5JsSAr/NyxbP7zIk/eQe5E0eQQ/53ZZZCLkaNDMpNXjZGq730ULCMkWJKe
         F38PJK9nN+VlPiT6TfM0LOM6w2CGoQo9TQUHMeFznEeOZi5VZbZuPbPk4heUyrWf4FmU
         OzTrhBO1c4u7cL7zZnqFFaDiGLj3Lb3TYN+RJdWB9jruLu0B1Rno/LM+g09bFC1sWg5y
         /va02lSKR+HJmhsI8V5lDdjhVQTnnzLFMyBwN4UXwoz3glwxyGgCNo2ndaRtrxgqLh5C
         dzAA==
X-Forwarded-Encrypted: i=1; AL+hErGUGHIBNTseNCvJ/ua5kjtOr4S6swZ7i/TFmPVmvf1z/SH9qn9ZII6VxGNhDjEib7kiVTdYbydJUNH3@vger.kernel.org
X-Gm-Message-State: AB4q+uEhUAoivRHDGv5gKtzyHk/PG5f+UFfAZ8UArA4bFKE2WmdlKDvY
	4bK6DJLgIrT1xI8yaSrYUWIGEP9CaLstRS8D5/jKt7cFmduG24vAyfeEg4f1wZTAc25wfYgPzYL
	hthK9uO/zdASB92UeFRVUNcf/obMe+Bk=
X-Gm-Gg: AZFdTZevLpk1mANqu6J5fpXFYizHovd+oJKVLPy6OTTDK1VNjdu3IUIBWZRCcy6iyB6
	w4YNS0Uch0QHiDlmVhajcLbVTVhfjahaY5PSyXMVk9M79ITXLVLgSSqLsT5kcZslg+2LDhxuH7f
	kxgVzwsXvixbFPBSIh5WCE4j9N6WZMeMUHVo1L+5ig+DwplIHBIh+OgmnHs1H3yUWi7/JnN4cUM
	6kN048AjcsHQyiFP6kAUdtdkuukDXcxN2bkbSLeMaCzciL2s/kxNY1unk7pFeHGap/A6dMUyXOM
	1MZSm7+pnlNfJeyfPV4bJLhMqz3M7R/nI2/haYm/jVB6ZoGTeYo6kvBrTi4CNtbE7xgixHWCd06
	NJPiKTuGfWtImZtQKjOsISMP2/g2boUJ4BElSzni2DcM21Cu/JfTTu4SCqHZUnWx16oyUQxc4Y5
	BYVXm8qHQsi/qmx8IO0/z7AI2aFzx7z1erav14vKSanIftYpcpx4EMM5Al
X-Received: by 2002:a05:6a00:84b:b0:8f2:44a1:ba5a with SMTP id
 d2e1a72fcca58-8f274dfbb34mr19793426b3a.50.1798586905169; Tue, 29 Dec 2026
 15:28:25 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223142343.974201-1-pointerliu@126.com>
In-Reply-To: <20261223142343.974201-1-pointerliu@126.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 29 Dec 2026 18:28:13 -0500
X-Gm-Features: Aa3M54p9fNUJduHYRYbDIxpt7cqqFTFoVyYcN4eNhyLp6WFrLvktFG2U6lB0Mh8
Message-ID: <CADvbK_cr-WeXJp62ZsFgiL5pLG=Ab-UP0iwh6bV1G7KvpTVPeA@mail.gmail.com>
Subject: Re: [PATCH net] sctp: pass af->sockaddr_len to sctp_add_bind_addr()
 for stack addresses
To: Zizhen Liu <pointerliu@126.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, MingXuan <omeux327@gmail.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:24=E2=80=AFAM Zizhen Liu <pointerliu@126.com> wro=
te:
>
> When adding an IPv4 address to an SCTP bind address list, callers should
> pass af->sockaddr_len to sctp_add_bind_addr() so that the trailing bytes
> beyond struct sockaddr_in in the kzalloc-allocated sctp_sockaddr_entry
> remain zeroed.
>
> Currently, union sctp_addr is 28 bytes (sizeof(struct sockaddr_in6)),
> whereas IPv4 address helpers only initialize the first 16 bytes
> (sizeof(struct sockaddr_in)). Three call sites populate a stack-backed
> union sctp_addr (directly or via sctp_init_addrs() in sctp_rcv()) and
> then pass sizeof(union sctp_addr) (28) to sctp_add_bind_addr():
>
>   - sctp_raw_to_bind_addrs() in net/sctp/bind_addr.c
>   - sctp_unpack_cookie() in net/sctp/sm_make_chunk.c
>   - sctp_send_asconf_add_ip() in net/sctp/socket.c
>
> This overwrites bytes [16..27] of addr->a with 12 bytes of uninitialized
> kernel stack memory, which inet_diag_msg_sctpladdrs_fill() copies out to
> unprivileged user space via NETLINK_SOCK_DIAG (INET_DIAG_LOCALS). The
> other sctp_add_bind_addr() callers either already pass af->sockaddr_len
> (sctp_do_bind()) or copy from existing kzalloc-backed sctp_sockaddr_entry
> lists, and asoc->peer.transport_addr_list (INET_DIAG_PEERS) already
> copies only af_specific->sockaddr_len in sctp_transport_init().
>
> Pass af->sockaddr_len at all three stack-backed call sites so trailing
> bytes in sctp_sockaddr_entry.a stay zero-initialized at the source.
>
> Fixes: 133800d1f028 ("sctp: fix copying more bytes than expected in sctp_=
add_bind_addr")
> Fixes: 8f840e47f190 ("sctp: add the sctp_diag.c file")
> Reported-by: MingXuan <omeux327@gmail.com>
> Closes: https://lore.kernel.org/netdev/20260730023309.21654-1-omeux327@gm=
ail.com/
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Cc: stable@kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
> ---
> Note: MingXuan <omeux327@gmail.com> previously proposed clearing the
> trailing bytes on the diag output side in v2:
>   https://lore.kernel.org/netdev/20260730023309.21654-1-omeux327@gmail.co=
m/
> This patch implements the producer-side fix suggested during review by
> Jakub Kicinski and Xin Long:
>   https://lore.kernel.org/netdev/CADvbK_f6qcqPj=3DYqFDfkgYzzw+wJp9k5fkH1j=
jgM6xn1rQggJw@mail.gmail.com/
>
>  net/sctp/bind_addr.c     | 2 +-
>  net/sctp/sm_make_chunk.c | 3 ++-
>  net/sctp/socket.c        | 2 +-
>  3 files changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> index 31737f144c7f..1b9bfac17816 100644
> --- a/net/sctp/bind_addr.c
> +++ b/net/sctp/bind_addr.c
> @@ -294,7 +294,7 @@ int sctp_raw_to_bind_addrs(struct sctp_bind_addr *bp,=
 __u8 *raw_addr_list,
>
>                 if (sctp_bind_addr_state(bp, &addr) !=3D -1)
>                         goto next;
> -               retval =3D sctp_add_bind_addr(bp, &addr, sizeof(addr),
> +               retval =3D sctp_add_bind_addr(bp, &addr, af->sockaddr_len=
,
>                                             SCTP_ADDR_SRC, gfp);
>                 if (retval)
>                         /* Can't finish building the list, clean up. */
> diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
> index 22207ac4de14..cf5b5d390ac4 100644
> --- a/net/sctp/sm_make_chunk.c
> +++ b/net/sctp/sm_make_chunk.c
> @@ -1882,8 +1882,9 @@ struct sctp_association *sctp_unpack_cookie(
>
>         /* Also, add the destination address. */
>         if (list_empty(&retval->base.bind_addr.address_list)) {
> +               af =3D sctp_get_af_specific(chunk->dest.sa.sa_family);
>                 sctp_add_bind_addr(&retval->base.bind_addr, &chunk->dest,
> -                                  sizeof(chunk->dest), SCTP_ADDR_SRC,
> +                                  af->sockaddr_len, SCTP_ADDR_SRC,
>                                    GFP_ATOMIC);
>         }
>
> diff --git a/net/sctp/socket.c b/net/sctp/socket.c
> index e97eb78e202f..8e2dbc46fbc0 100644
> --- a/net/sctp/socket.c
> +++ b/net/sctp/socket.c
> @@ -675,7 +675,7 @@ static int sctp_send_asconf_add_ip(struct sock       =
       *sk,
>                         af =3D sctp_get_af_specific(addr->v4.sin_family);
>                         memcpy(&saveaddr, addr, af->sockaddr_len);
>                         retval =3D sctp_add_bind_addr(bp, &saveaddr,
> -                                                   sizeof(saveaddr),
> +                                                   af->sockaddr_len,
>                                                     SCTP_ADDR_NEW, GFP_AT=
OMIC);
>                         addr_buf +=3D af->sockaddr_len;
>                 }
> --
> 2.43.0
>
>

Acked-by: Xin Long <lucien.xin@gmail.com>
