<style>


    .pagination li a {
        position: relative;
        display: inline-block;
        font-size: 16px;
        height: 50px;
        width: 50px;
        line-height: 50px;
        text-align: center;
        color: #141417;
        z-index: 1;
        border: 1px solid #e5e5e5;
        transition: all 500ms ease;
    }

    .pagination li.active  {
        background: #e25712;
        border-color: #e25712;
    }
    .pagination li.active  {
        color: #fff;
    }

    .pagination li {
        position: relative;
        display: inline-block;
        margin: 0px 3.5px;
        font-size: 16px;
        height: 50px;
        width: 50px;
        line-height: 50px;
        text-align: center;
        color: #141417;
    }

    .pagination {
        position: relative;
        display: block;
        text-align:center;
    }
    .gal-photo {
        width:100%;
        heigh:300px;
        object-fit: contain;
        border: 5px solid red;
    }
</style>

<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->visa_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Visa</h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#">Visa</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Visa</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-5 cmscontent">
        <div class="row">
            <div class="col-lg-12">
                <h4 class="text-center">We Make Your Visa Processing Hassle Free </h4>
                <h3 class="org-col text-center">Why choose us?</h3>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-12">


                <div class="row justify-content-center py-5 visaicons">
                    <?php foreach ($why_choose as $row) { ?>
                        <div class="col-lg-2 col-md-4">
                            <img src="<?= base_url() ?>uploads/<?= $row->image ?>" alt="">
                            <h4><?= $row->title ?></h4>
                        </div>
                    <?php } ?>

                </div>


            </div>
        </div>
        <div class="row justify-content-center">
            <div class="col-lg-5">
                <form>
                    <div class="input-group mb-3">
                        <input type="text" name="country_name" value="<?= $this->input->get_post('country_name') ?>"class="form-control" placeholder="Search Country">
                        <button class="btn btn-secondary" type="submit" id="button-addon2"><i class="fal fa-search fa-lg"></i></button>
                    </div>
                </form>
            </div>
        </div>
        <div class="row pb-5">
            <div class="col-lg-12">
                <ul class="countrieslist">
                    <?php foreach ($visa as $row) { ?>
                        <li><a href="<?= base_url() ?>visa_view/<?= $row->slug ?>"><?= $row->country_name ?></a></li>
                    <?php } ?>
                    <!--                    <li><a href="visa-view.php">ALGERIA</a></li>
                                        <li><a href="visa-view.php">ANDORRA</a></li>
                                        <li><a href="visa-view.php">ANGOLA</a></li>
                                        <li><a href="visa-view.php">ARMENIA</a></li>
                                        <li><a href="visa-view.php">AUSTRALIA</a></li>
                                        <li><a href="visa-view.php">AUSTRIA</a></li>
                                        <li><a href="visa-view.php">AZERBAJJAN</a></li>
                                        <li><a href="visa-view.php">BAHAMAS</a></li>
                                        <li><a href="visa-view.php">BAHRAIN</a></li>
                                        <li><a href="visa-view.php">BANGLADESH</a></li>
                                        <li><a href="visa-view.php">BARBADOS</a></li>
                                        <li><a href="visa-view.php">BELARUS</a></li>
                                        <li><a href="visa-view.php">BELGIUM</a></li>
                                        <li><a href="visa-view.php">BELIZE</a></li>
                                        <li><a href="visa-view.php">BHUTAN</a></li>
                                        <li><a href="visa-view.php">BOSNIA</a></li>
                                        <li><a href="visa-view.php">BRAZIL</a></li>
                                        <li><a href="visa-view.php">BULGARIA</a></li>
                                        <li><a href="visa-view.php">BURKINA FASO</a></li>-->
                </ul>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-12">
                <nav aria-label="Page navigation example">
                    <ul class="pagination justify-content-center">

                        <?php echo $pagination['pagination'] ?>


                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
